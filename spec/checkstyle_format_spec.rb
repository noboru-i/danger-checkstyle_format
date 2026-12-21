# frozen_string_literal: true

require File.expand_path("spec_helper", __dir__)

module Danger
  describe Danger::DangerCheckstyleFormat do
    it "should be a plugin" do
      expect(Danger::DangerCheckstyleFormat.new(nil)).to be_a Danger::Plugin
    end

    describe "with Dangerfile" do
      before do
        @dangerfile = testing_dangerfile
        @checkstyle_format = @dangerfile.checkstyle_format
      end

      [[:report, "spec/fixtures/checkstyle.xml"], [:report_by_text, nil]].each do |method_name, file|
        describe "##{method_name}" do
          let(:input) { file || File.read("spec/fixtures/checkstyle.xml") }

          before { @checkstyle_format.base_path = "/path/to" }

          it "reports inline by default" do
            @checkstyle_format.public_send(method_name, input)
            expect(@checkstyle_format.violation_report[:warnings].size).to eq(4)
          end

          it "accepts the legacy positional true flag" do
            @checkstyle_format.public_send(method_name, input, true)
            expect(@checkstyle_format.violation_report[:warnings].size).to eq(4)
          end

          it "accepts the true keyword flag" do
            @checkstyle_format.public_send(method_name, input, inline_mode: true)
            expect(@checkstyle_format.violation_report[:warnings].size).to eq(4)
          end

          it "preserves the historical error for positional false" do
            expect { @checkstyle_format.public_send(method_name, input, false) }.to raise_error(RuntimeError, "not implemented.")
          end

          it "preserves the historical error for keyword false" do
            expect { @checkstyle_format.public_send(method_name, input, inline_mode: false) }.to raise_error(RuntimeError, "not implemented.")
          end
        end
      end

      describe "inline warning locations" do
        let(:xml) { File.read("spec/fixtures/checkstyle.xml") }
        let(:warnings) { @checkstyle_format.violation_report[:warnings] }

        it "reports every file when the XML declaration is absent" do
          @checkstyle_format.base_path = "/path/to"
          @checkstyle_format.report_by_text(xml.lines.drop(1).join)

          expect(warnings.map { |warning| [warning.file, warning.line] }).to eq(
            [["XXX.java", 0], ["YYY.java", 9], ["YYY.java", 12], ["YYY.java", 15]]
          )
        end

        it "strips a literal workspace prefix containing parentheses" do
          @checkstyle_format.base_path = "/jobs/project-(PR)/workspace@2/"
          @checkstyle_format.report_by_text(xml.gsub("/path/to/", @checkstyle_format.base_path))

          expect(warnings.first).to eq(Violation.new("File does not end with a newline.", false, "XXX.java", 0))
        end

        it "leaves a different directory intact when the base path contains a dot" do
          @checkstyle_format.base_path = "/path.to"
          @checkstyle_format.report_by_text(xml)

          expect(warnings.first.file).to eq("/path/to/XXX.java")
        end
      end

      describe ".send_inline_comment" do
        it "calls certain argument" do
          errors = [
            CheckstyleError.new("XXX.java", 1, nil, "error", "test message1.", "source"),
            CheckstyleError.new("YYY.java", 2, nil, "error", "test message2.", "source")
          ]
          @checkstyle_format.send(:send_inline_comment, errors)
          expect(@checkstyle_format.status_report[:warnings]).to eq(["test message1.", "test message2."])
          expect(@checkstyle_format.violation_report[:warnings][0]).to eq(Violation.new("test message1.", false, "XXX.java", 1))
          expect(@checkstyle_format.violation_report[:warnings][1]).to eq(Violation.new("test message2.", false, "YYY.java", 2))
        end
      end

      describe ".parse" do
        subject(:errors) do
          @checkstyle_format.base_path = "/path/to"
          @checkstyle_format.send(:parse, File.read("spec/fixtures/checkstyle.xml"))
        end
        it "have 4 items" do
          expect(errors.size).to be 4
        end

        it "is mapped CheckstyleError about index is 0" do
          expect(errors[0].file_name).to eq("XXX.java")
          expect(errors[0].line).to eq(0)
          expect(errors[0].column).to be_nil
          expect(errors[0].severity).to eq("error")
          expect(errors[0].message).to eq("File does not end with a newline.")
          expect(errors[0].source).to eq("com.puppycrawl.tools.checkstyle.checks.NewlineAtEndOfFileCheck")
        end

        it "is mapped CheckstyleError about index is 2" do
          expect(errors[2].file_name).to eq("YYY.java")
          expect(errors[2].line).to eq(12)
          expect(errors[2].column).to eq(13)
          expect(errors[2].severity).to eq("error")
          expect(errors[2].message).to eq("Name 'enableOcr' must match pattern '^[A-Z][A-Z0-9]*(_[A-Z0-9]+)*$'.")
          expect(errors[2].source).to eq("com.puppycrawl.tools.checkstyle.checks.naming.ConstantNameCheck")
        end
      end
    end
  end
end

# frozen_string_literal: true

module Avm
  module Tools
    class Runner
      class Source < ::Avm::Sources::Runner
        class Update
          runner_with :help, :include_exclude do
            desc 'Update local project.'
            bool_opt '-s', '--subs', 'Update the subs.'
          end

          # @return [String]
          def help_extra_text
            help_list_section('Changes', runner_context.call(:subject).update_changes_ids)
          end

          def run
            infov 'Path', runner_context.call(:subject).path
            runner_context.call(:subject).update(selection)
          end

          private

          # @return [Avm::Sources::Update::Selection]
          def selection
            ::Avm::Sources::Update::Selection.new.includes(include).excludes(exclude)
              .subs(parsed.subs?)
          end
        end
      end
    end
  end
end

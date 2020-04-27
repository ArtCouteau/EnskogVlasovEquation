function system = updateSolutionVariable(system)


    
%     for iSV = 1:numel(solVariable.variables)
%         tFieldNamesT = fieldnames(system.solver.variables.(solVariable.variables{iSV}));
%         for jFNT = 1:numel(tFieldNamesT)
%             solVariable.field.(tFieldNamesT{jFNT}) = ...
%                 addToSolutionVariable( ...
%                     type, ...
%                     solVariable.field, ...
%                     system.solver.variables.(solVariable.variables{iSV})).field.(tFieldNamesT{jFNT});
%         end
%     end


% ----- Local function addToSolutionVariable -----
% function solVariableField = addToSolutionVariable(type, solVariableField, varField)
%     % Adds varField to solVariable.field
%     
%     switch type
%         case 'scalar'
%             solVariableField = [solVariableField; varField];
%             
%         case {'vector','symmMatrix'}
%             fieldnamesVF = fieldnames(varField);
%             for iFN = 1:numel(fieldnamesVF)
%                 solVariableField = [solVariableField; solVariableField.(fieldnamesVF{iFN})];
%             end
%             
%         otherwise
%             error(['Unknown type of variable ' type])
%     end
% end
end

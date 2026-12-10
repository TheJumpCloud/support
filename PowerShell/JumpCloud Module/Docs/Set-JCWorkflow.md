---
external help file: JumpCloud-help.xml
Module Name: JumpCloud
online version: https://github.com/TheJumpCloud/support/wiki/
schema: 2.0.0
---

# Set-JCWorkflow

## SYNOPSIS
Updates an existing JumpCloud workflow.

## SYNTAX

```
Set-JCWorkflow [-Id] <String> [[-Name] <String>] [[-ExecutionRole] <String>] [[-Dsl] <Object>]
 [[-Description] <String>] [[-Status] <String>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Set-JCWorkflow updates an existing workflow in the connected JumpCloud organization.
If optional parameters (like Dsl or ExecutionRoleId) are omitted, their existing values are preserved.

## EXAMPLES

### EXAMPLE 1
```
Set-JCWorkflow -Id '673dd658ac4a0658c780f9ff' -Name "Updated Workflow Name"
```

## PARAMETERS

### -Description
The new description of the workflow.

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Dsl
JSON definition of the workflow DSL.

```yaml
Type: System.Object
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ExecutionRole
The Role ID or Role Name used to identify the workflow execution. Aliased to ExecutionRoleId, WorkflowRole, and role_id.

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: ExecutionRoleId, WorkflowRole, role_id, execution_role_id

Required: False
Position: 3
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Id
The ID of the workflow to update.

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: workflow_id

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
The new name of the workflow.

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Status
Status of the workflow.
Valid values are 'active' or 'inactive'.

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Confirm
Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: (All)
Aliases: cf

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: (All)
Aliases: wi

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable. For more information, see [about_CommonParameters](http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

## RELATED LINKS

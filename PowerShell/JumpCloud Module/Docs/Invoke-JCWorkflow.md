---
external help file: JumpCloud-help.xml
Module Name: JumpCloud
online version: https://github.com/TheJumpCloud/support/wiki/
schema: 2.0.0
---

# Invoke-JCWorkflow

## SYNOPSIS
Manually triggers or invokes an existing JumpCloud workflow.

## SYNTAX

### ById (Default)
```
Invoke-JCWorkflow -Id <String> [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ByName
```
Invoke-JCWorkflow -Name <String> [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Invoke-JCWorkflow triggers an execution run for a specified workflow using its ID or Name.

## EXAMPLES

### EXAMPLE 1
```
Invoke-JCWorkflow -Id '673dd658ac4a0658c780f9ff'
```

### EXAMPLE 2
```
Invoke-JCWorkflow -Name 'Daily User Sync'
```

## PARAMETERS

### -Id
The ID of the workflow to invoke.

```yaml
Type: System.String
Parameter Sets: ById
Aliases: workflow_id

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
The Name of the workflow to invoke.

```yaml
Type: System.String
Parameter Sets: ByName
Aliases:

Required: True
Position: Named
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
Shows what would happen if the cmdlet runs.
The cmdlet is not run.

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

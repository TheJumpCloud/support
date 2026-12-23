---
external help file: JumpCloud-help.xml
Module Name: JumpCloud
online version: https://github.com/TheJumpCloud/support/wiki/
schema: 2.0.0
---

# Get-JCWorkflowRun

## SYNOPSIS
Gets execution runs for JumpCloud workflows.

## SYNTAX

### All (Default)
```
Get-JCWorkflowRun [<CommonParameters>]
```

### ById
```
Get-JCWorkflowRun -Id <String> [<CommonParameters>]
```

### ByName
```
Get-JCWorkflowRun -Name <String> [<CommonParameters>]
```

### ByRunId
```
Get-JCWorkflowRun -RunId <String> [<CommonParameters>]
```

## DESCRIPTION
Get-JCWorkflowRun retrieves execution run history and status for all workflows or for a specific workflow filtered by ID or Name.

## EXAMPLES

### EXAMPLE 1
```
Get-JCWorkflowRun
```

### EXAMPLE 2
```
Get-JCWorkflowRun -Id '673dd658ac4a0658c780f9ff'
```

### EXAMPLE 3
```
Get-JCWorkflowRun -Name 'Daily User Sync'
```

## PARAMETERS

### -Id
The Workflow ID or Workflow Run ID to retrieve.

```yaml
Type: System.String
Parameter Sets: ById
Aliases: workflow_id

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Name
The Name of the workflow to retrieve runs for.

```yaml
Type: System.String
Parameter Sets: ByName
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RunId
The specific Workflow Run ID to retrieve.

```yaml
Type: System.String
Parameter Sets: ByRunId
Aliases: run_id

Required: True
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

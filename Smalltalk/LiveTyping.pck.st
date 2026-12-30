'From Cuis7.11 [latest update: #8442] on 30 December 2026 at 7:44:15 pm'!
'Description Add failing tests: the tests of the method type checker ask the new checker for alerts'!
!provides: 'LiveTyping' '1.248.0'!
!requires: '__LiveTyping-TestData__' '1.0.0' '1.*.*'!
!requires: 'BaseImageTests' '1.450.0' '1.*.*'!
!requires: 'StreamExtensionsTests' '1.0.0' '1.*.*'!
SystemOrganization addCategory: #LiveTyping!
SystemOrganization addCategory: #'LiveTyping-Playground'!
SystemOrganization addCategory: #'LiveTyping-Refactoring'!
SystemOrganization addCategory: #'LiveTyping-Tests'!
SystemOrganization addCategory: #'LiveTyping-TypeChecking'!
SystemOrganization addCategory: #'LiveTyping-TypeChecking-Tests'!
SystemOrganization addCategory: #'LiveTyping-ContextAppliers-Tests'!
SystemOrganization addCategory: #'LiveTyping-ContextAppliers'!
SystemOrganization addCategory: #'LiveTyping-TypeCheckingDragon-Tests'!
SystemOrganization addCategory: #'LiveTyping-TypeCheckingDragon'!


!classDefinition: #ActualMessageSendsCollector category: #LiveTyping!
ParseNodeVisitor subclass: #ActualMessageSendsCollector
	instanceVariableNames: 'sent toAnalize sentSelector sentMethodClass sureMessageSends possibleMessageSends toAnalizeMethodClass isToAnalizeInSuperclass'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'ActualMessageSendsCollector class' category: #LiveTyping!
ActualMessageSendsCollector class
	instanceVariableNames: ''!

!classDefinition: #MultiImplementorsActualMessageSendsCollector category: #LiveTyping!
ParseNodeVisitor subclass: #MultiImplementorsActualMessageSendsCollector
	instanceVariableNames: 'sentImplementors sendersInfo completeSureSenders partialSureSenders possibleSenders messageList numberOfTitles'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'MultiImplementorsActualMessageSendsCollector class' category: #LiveTyping!
MultiImplementorsActualMessageSendsCollector class
	instanceVariableNames: ''!

!classDefinition: #ParseNodeContextAdaptedVisitor category: #'LiveTyping-ContextAppliers'!
ParseNodeVisitor subclass: #ParseNodeContextAdaptedVisitor
	instanceVariableNames: 'contextApplier'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers'!
!classDefinition: 'ParseNodeContextAdaptedVisitor class' category: #'LiveTyping-ContextAppliers'!
ParseNodeContextAdaptedVisitor class
	instanceVariableNames: ''!

!classDefinition: #ContextAppliersMethodVisitor category: #'LiveTyping-ContextAppliers'!
ParseNodeContextAdaptedVisitor subclass: #ContextAppliersMethodVisitor
	instanceVariableNames: 'compiledMethod parseNode contextNode methodNode liveType incompleteTypeInfoReasons'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers'!
!classDefinition: 'ContextAppliersMethodVisitor class' category: #'LiveTyping-ContextAppliers'!
ContextAppliersMethodVisitor class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckerDragonMethodVisitor category: #'LiveTyping-TypeCheckingDragon'!
ParseNodeContextAdaptedVisitor subclass: #TypeCheckerDragonMethodVisitor
	instanceVariableNames: 'compiledMethod methodNode issues'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeCheckingDragon'!
!classDefinition: 'TypeCheckerDragonMethodVisitor class' category: #'LiveTyping-TypeCheckingDragon'!
TypeCheckerDragonMethodVisitor class
	instanceVariableNames: ''!

!classDefinition: #ReceiverTypesOfMessageSendsConform category: #'LiveTyping-Refactoring'!
ParseNodeVisitor subclass: #ReceiverTypesOfMessageSendsConform
	instanceVariableNames: 'senders implementors sentSelector types currentSender notIncludedReceiverTypesInMessageSends currentSenderMethodClass'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Refactoring'!
!classDefinition: 'ReceiverTypesOfMessageSendsConform class' category: #'LiveTyping-Refactoring'!
ReceiverTypesOfMessageSendsConform class
	instanceVariableNames: ''!

!classDefinition: #MethodTypeCheckerVisitor category: #'LiveTyping-TypeChecking'!
ParseNodeVisitor subclass: #MethodTypeCheckerVisitor
	instanceVariableNames: 'errors warnings methodNode actualMethod problems methodReference blockCastingApplier castingApplierBuilder'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'MethodTypeCheckerVisitor class' category: #'LiveTyping-TypeChecking'!
MethodTypeCheckerVisitor class
	instanceVariableNames: ''!

!classDefinition: #MethodNotAnnotatingTypes category: #LiveTyping!
Error subclass: #MethodNotAnnotatingTypes
	instanceVariableNames: 'method'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'MethodNotAnnotatingTypes class' category: #LiveTyping!
MethodNotAnnotatingTypes class
	instanceVariableNames: ''!

!classDefinition: #CanNotChangeSelectorWithNotIncludedTypes category: #'LiveTyping-Refactoring'!
RefactoringError subclass: #CanNotChangeSelectorWithNotIncludedTypes
	instanceVariableNames: 'messageSendsWithInvalidReceiverTypes'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Refactoring'!
!classDefinition: 'CanNotChangeSelectorWithNotIncludedTypes class' category: #'LiveTyping-Refactoring'!
CanNotChangeSelectorWithNotIncludedTypes class
	instanceVariableNames: ''!

!classDefinition: #ActualSendersMessageSet category: #LiveTyping!
MethodSet subclass: #ActualSendersMessageSet
	instanceVariableNames: 'sentImplementors'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'ActualSendersMessageSet class' category: #LiveTyping!
ActualSendersMessageSet class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckingResultSet category: #'LiveTyping-TypeChecking'!
MethodSet subclass: #TypeCheckingResultSet
	instanceVariableNames: 'methodTypeChecker showProblems'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'TypeCheckingResultSet class' category: #'LiveTyping-TypeChecking'!
TypeCheckingResultSet class
	instanceVariableNames: ''!

!classDefinition: #ActualImplementorsFinder category: #LiveTyping!
Object subclass: #ActualImplementorsFinder
	instanceVariableNames: 'selector liveType notImplemented implementors'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'ActualImplementorsFinder class' category: #LiveTyping!
ActualImplementorsFinder class
	instanceVariableNames: ''!

!classDefinition: #AllActualImplementors category: #LiveTyping!
ActualImplementorsFinder subclass: #AllActualImplementors
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'AllActualImplementors class' category: #LiveTyping!
AllActualImplementors class
	instanceVariableNames: ''!

!classDefinition: #AllActualLocalImplementors category: #LiveTyping!
ActualImplementorsFinder subclass: #AllActualLocalImplementors
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'AllActualLocalImplementors class' category: #LiveTyping!
AllActualLocalImplementors class
	instanceVariableNames: ''!

!classDefinition: #BrowseActualSelectors category: #LiveTyping!
Object subclass: #BrowseActualSelectors
	instanceVariableNames: 'methodNode class cursorPosition morph methodToLookUp incompleteTypeInfoReasons sentSelector receiverLiveType receiverNode'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'BrowseActualSelectors class' category: #LiveTyping!
BrowseActualSelectors class
	instanceVariableNames: ''!

!classDefinition: #BrowseActualImplementors category: #LiveTyping!
BrowseActualSelectors subclass: #BrowseActualImplementors
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'BrowseActualImplementors class' category: #LiveTyping!
BrowseActualImplementors class
	instanceVariableNames: ''!

!classDefinition: #BrowseActualLocalImplementors category: #LiveTyping!
BrowseActualImplementors subclass: #BrowseActualLocalImplementors
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'BrowseActualLocalImplementors class' category: #LiveTyping!
BrowseActualLocalImplementors class
	instanceVariableNames: ''!

!classDefinition: #BrowseActualSenders category: #LiveTyping!
BrowseActualSelectors subclass: #BrowseActualSenders
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'BrowseActualSenders class' category: #LiveTyping!
BrowseActualSenders class
	instanceVariableNames: ''!

!classDefinition: #IncompleteTypeInfo category: #LiveTyping!
Object subclass: #IncompleteTypeInfo
	instanceVariableNames: 'methodReference reasonDescription'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'IncompleteTypeInfo class' category: #LiveTyping!
IncompleteTypeInfo class
	instanceVariableNames: ''!

!classDefinition: #IncompleteTypeInfoError category: #LiveTyping!
IncompleteTypeInfo subclass: #IncompleteTypeInfoError
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'IncompleteTypeInfoError class' category: #LiveTyping!
IncompleteTypeInfoError class
	instanceVariableNames: ''!

!classDefinition: #IncompleteTypeInfoWarning category: #LiveTyping!
IncompleteTypeInfo subclass: #IncompleteTypeInfoWarning
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'IncompleteTypeInfoWarning class' category: #LiveTyping!
IncompleteTypeInfoWarning class
	instanceVariableNames: ''!

!classDefinition: #LiveType category: #LiveTyping!
Object subclass: #LiveType
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'LiveType class' category: #LiveTyping!
LiveType class
	instanceVariableNames: ''!

!classDefinition: #ClassLiveType category: #LiveTyping!
LiveType subclass: #ClassLiveType
	instanceVariableNames: 'class'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'ClassLiveType class' category: #LiveTyping!
ClassLiveType class
	instanceVariableNames: ''!

!classDefinition: #DynamicType category: #LiveTyping!
LiveType subclass: #DynamicType
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'DynamicType class' category: #LiveTyping!
DynamicType class
	instanceVariableNames: ''!

!classDefinition: #ClassType category: #LiveTyping!
DynamicType subclass: #ClassType
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'ClassType class' category: #LiveTyping!
ClassType class
	instanceVariableNames: ''!

!classDefinition: #InstanceType category: #LiveTyping!
DynamicType subclass: #InstanceType
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'InstanceType class' category: #LiveTyping!
InstanceType class
	instanceVariableNames: ''!

!classDefinition: #SelfType category: #LiveTyping!
DynamicType subclass: #SelfType
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'SelfType class' category: #LiveTyping!
SelfType class
	instanceVariableNames: ''!

!classDefinition: #EmptyLiveType category: #LiveTyping!
LiveType subclass: #EmptyLiveType
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'EmptyLiveType class' category: #LiveTyping!
EmptyLiveType class
	instanceVariableNames: ''!

!classDefinition: #ManyClassesLiveType category: #LiveTyping!
LiveType subclass: #ManyClassesLiveType
	instanceVariableNames: 'classes'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'ManyClassesLiveType class' category: #LiveTyping!
ManyClassesLiveType class
	instanceVariableNames: ''!

!classDefinition: #CommonSuperclassLiveType category: #LiveTyping!
ManyClassesLiveType subclass: #CommonSuperclassLiveType
	instanceVariableNames: 'commonSuperclass'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'CommonSuperclassLiveType class' category: #LiveTyping!
CommonSuperclassLiveType class
	instanceVariableNames: ''!

!classDefinition: #StructuralLiveType category: #LiveTyping!
ManyClassesLiveType subclass: #StructuralLiveType
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'StructuralLiveType class' category: #LiveTyping!
StructuralLiveType class
	instanceVariableNames: ''!

!classDefinition: #UnionLiveType category: #LiveTyping!
ManyClassesLiveType subclass: #UnionLiveType
	instanceVariableNames: 'types'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'UnionLiveType class' category: #LiveTyping!
UnionLiveType class
	instanceVariableNames: ''!

!classDefinition: #NilableLiveType category: #LiveTyping!
LiveType subclass: #NilableLiveType
	instanceVariableNames: 'type'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'NilableLiveType class' category: #LiveTyping!
NilableLiveType class
	instanceVariableNames: ''!

!classDefinition: #LiveTyping category: #LiveTyping!
Object subclass: #LiveTyping
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'LiveTyping class' category: #LiveTyping!
LiveTyping class
	instanceVariableNames: ''!

!classDefinition: #ParseNodeTypeInfo category: #LiveTyping!
Object subclass: #ParseNodeTypeInfo
	instanceVariableNames: 'parseNodeToAnalize typeInfo method'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'ParseNodeTypeInfo class' category: #LiveTyping!
ParseNodeTypeInfo class
	instanceVariableNames: ''!

!classDefinition: #ParseNodeTypesDisplay category: #LiveTyping!
Object subclass: #ParseNodeTypesDisplay
	instanceVariableNames: 'parseNodeToAnalize methodNodeOwner definingClass methodToAnalyze liveType incompleteTypeInfoReasons labels lines selectedIndex icons actions'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'ParseNodeTypesDisplay class' category: #LiveTyping!
ParseNodeTypesDisplay class
	instanceVariableNames: ''!

!classDefinition: #InstanceVariableTypesDisplay category: #LiveTyping!
ParseNodeTypesDisplay subclass: #InstanceVariableTypesDisplay
	instanceVariableNames: 'instVarTypeInfo'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'InstanceVariableTypesDisplay class' category: #LiveTyping!
InstanceVariableTypesDisplay class
	instanceVariableNames: ''!

!classDefinition: #SenderInfo category: #LiveTyping!
Object subclass: #SenderInfo
	instanceVariableNames: 'sender sureSenders possibleSenders sentImplementors'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'SenderInfo class' category: #LiveTyping!
SenderInfo class
	instanceVariableNames: ''!

!classDefinition: #VariableTypeInfo category: #LiveTyping!
Object subclass: #VariableTypeInfo
	instanceVariableNames: 'rawTypes'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'VariableTypeInfo class' category: #LiveTyping!
VariableTypeInfo class
	instanceVariableNames: ''!

!classDefinition: #InstanceVariableTypeInfo category: #LiveTyping!
VariableTypeInfo subclass: #InstanceVariableTypeInfo
	instanceVariableNames: 'class variableName'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'InstanceVariableTypeInfo class' category: #LiveTyping!
InstanceVariableTypeInfo class
	instanceVariableNames: ''!

!classDefinition: #HierarchyInstanceVariableTypeInfo category: #LiveTyping!
InstanceVariableTypeInfo subclass: #HierarchyInstanceVariableTypeInfo
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'HierarchyInstanceVariableTypeInfo class' category: #LiveTyping!
HierarchyInstanceVariableTypeInfo class
	instanceVariableNames: ''!

!classDefinition: #LocalInstanceVariableTypeInfo category: #LiveTyping!
InstanceVariableTypeInfo subclass: #LocalInstanceVariableTypeInfo
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'LocalInstanceVariableTypeInfo class' category: #LiveTyping!
LocalInstanceVariableTypeInfo class
	instanceVariableNames: ''!

!classDefinition: #MethodVariableTypeInfo category: #LiveTyping!
VariableTypeInfo subclass: #MethodVariableTypeInfo
	instanceVariableNames: 'method variableName'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'MethodVariableTypeInfo class' category: #LiveTyping!
MethodVariableTypeInfo class
	instanceVariableNames: ''!

!classDefinition: #ReturnTypeInfo category: #LiveTyping!
VariableTypeInfo subclass: #ReturnTypeInfo
	instanceVariableNames: 'method'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'ReturnTypeInfo class' category: #LiveTyping!
ReturnTypeInfo class
	instanceVariableNames: ''!

!classDefinition: #VariablesTypes category: #LiveTyping!
Object subclass: #VariablesTypes
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'VariablesTypes class' category: #LiveTyping!
VariablesTypes class
	instanceVariableNames: ''!

!classDefinition: #InstanceVariablesTypes category: #LiveTyping!
VariablesTypes subclass: #InstanceVariablesTypes
	instanceVariableNames: 'class rawTypes'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'InstanceVariablesTypes class' category: #LiveTyping!
InstanceVariablesTypes class
	instanceVariableNames: ''!

!classDefinition: #MethodVariablesTypes category: #LiveTyping!
VariablesTypes subclass: #MethodVariablesTypes
	instanceVariableNames: 'method methodProperties'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'MethodVariablesTypes class' category: #LiveTyping!
MethodVariablesTypes class
	instanceVariableNames: ''!

!classDefinition: #TypeContextApplier category: #'LiveTyping-ContextAppliers'!
Object subclass: #TypeContextApplier
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers'!
!classDefinition: 'TypeContextApplier class' category: #'LiveTyping-ContextAppliers'!
TypeContextApplier class
	instanceVariableNames: ''!

!classDefinition: #CastingRejectingContextApplier category: #'LiveTyping-ContextAppliers'!
TypeContextApplier subclass: #CastingRejectingContextApplier
	instanceVariableNames: 'objectToApply shouldFilter previousContext'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers'!
!classDefinition: 'CastingRejectingContextApplier class' category: #'LiveTyping-ContextAppliers'!
CastingRejectingContextApplier class
	instanceVariableNames: ''!

!classDefinition: #EqualsClassTypeContextApplier category: #'LiveTyping-ContextAppliers'!
CastingRejectingContextApplier subclass: #EqualsClassTypeContextApplier
	instanceVariableNames: 'type'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers'!
!classDefinition: 'EqualsClassTypeContextApplier class' category: #'LiveTyping-ContextAppliers'!
EqualsClassTypeContextApplier class
	instanceVariableNames: ''!

!classDefinition: #IsKindOfTypeContextApplier category: #'LiveTyping-ContextAppliers'!
CastingRejectingContextApplier subclass: #IsKindOfTypeContextApplier
	instanceVariableNames: 'type'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers'!
!classDefinition: 'IsKindOfTypeContextApplier class' category: #'LiveTyping-ContextAppliers'!
IsKindOfTypeContextApplier class
	instanceVariableNames: ''!

!classDefinition: #IsTypeMessageContextApplier category: #'LiveTyping-ContextAppliers'!
CastingRejectingContextApplier subclass: #IsTypeMessageContextApplier
	instanceVariableNames: 'messageSelector'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers'!
!classDefinition: 'IsTypeMessageContextApplier class' category: #'LiveTyping-ContextAppliers'!
IsTypeMessageContextApplier class
	instanceVariableNames: ''!

!classDefinition: #EqualsToLiteralContextApplier category: #'LiveTyping-ContextAppliers'!
TypeContextApplier subclass: #EqualsToLiteralContextApplier
	instanceVariableNames: 'type objectToApply shouldFilter previousContext'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers'!
!classDefinition: 'EqualsToLiteralContextApplier class' category: #'LiveTyping-ContextAppliers'!
EqualsToLiteralContextApplier class
	instanceVariableNames: ''!

!classDefinition: #GeneralContextApplier category: #'LiveTyping-ContextAppliers'!
TypeContextApplier subclass: #GeneralContextApplier
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers'!
!classDefinition: 'GeneralContextApplier class' category: #'LiveTyping-ContextAppliers'!
GeneralContextApplier class
	instanceVariableNames: ''!

!classDefinition: #LogicalContextApplier category: #'LiveTyping-ContextAppliers'!
TypeContextApplier subclass: #LogicalContextApplier
	instanceVariableNames: 'contextAppliers previousContext'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers'!
!classDefinition: 'LogicalContextApplier class' category: #'LiveTyping-ContextAppliers'!
LogicalContextApplier class
	instanceVariableNames: ''!

!classDefinition: #ConjunctionContextApplier category: #'LiveTyping-ContextAppliers'!
LogicalContextApplier subclass: #ConjunctionContextApplier
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers'!
!classDefinition: 'ConjunctionContextApplier class' category: #'LiveTyping-ContextAppliers'!
ConjunctionContextApplier class
	instanceVariableNames: ''!

!classDefinition: #DisjunctionContextApplier category: #'LiveTyping-ContextAppliers'!
LogicalContextApplier subclass: #DisjunctionContextApplier
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers'!
!classDefinition: 'DisjunctionContextApplier class' category: #'LiveTyping-ContextAppliers'!
DisjunctionContextApplier class
	instanceVariableNames: ''!

!classDefinition: #ContextAppliersTestTopClass category: #'LiveTyping-ContextAppliers-Tests'!
Object subclass: #ContextAppliersTestTopClass
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers-Tests'!
!classDefinition: 'ContextAppliersTestTopClass class' category: #'LiveTyping-ContextAppliers-Tests'!
ContextAppliersTestTopClass class
	instanceVariableNames: ''!

!classDefinition: #ContextAppliersTestLeafClassB category: #'LiveTyping-ContextAppliers-Tests'!
ContextAppliersTestTopClass subclass: #ContextAppliersTestLeafClassB
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers-Tests'!
!classDefinition: 'ContextAppliersTestLeafClassB class' category: #'LiveTyping-ContextAppliers-Tests'!
ContextAppliersTestLeafClassB class
	instanceVariableNames: ''!

!classDefinition: #ContextAppliersTestMiddleClassA category: #'LiveTyping-ContextAppliers-Tests'!
ContextAppliersTestTopClass subclass: #ContextAppliersTestMiddleClassA
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers-Tests'!
!classDefinition: 'ContextAppliersTestMiddleClassA class' category: #'LiveTyping-ContextAppliers-Tests'!
ContextAppliersTestMiddleClassA class
	instanceVariableNames: ''!

!classDefinition: #ContextAppliersTestLeafClassA category: #'LiveTyping-ContextAppliers-Tests'!
ContextAppliersTestMiddleClassA subclass: #ContextAppliersTestLeafClassA
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers-Tests'!
!classDefinition: 'ContextAppliersTestLeafClassA class' category: #'LiveTyping-ContextAppliers-Tests'!
ContextAppliersTestLeafClassA class
	instanceVariableNames: ''!

!classDefinition: #TypesWithContextAppliersTestMethods category: #'LiveTyping-ContextAppliers-Tests'!
Object subclass: #TypesWithContextAppliersTestMethods
	instanceVariableNames: 'instance1 vInstance vAutcomplete'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers-Tests'!
!classDefinition: 'TypesWithContextAppliersTestMethods class' category: #'LiveTyping-ContextAppliers-Tests'!
TypesWithContextAppliersTestMethods class
	instanceVariableNames: ''!

!classDefinition: #ClosureTypeExamples category: #'LiveTyping-Playground'!
Object subclass: #ClosureTypeExamples
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Playground'!
!classDefinition: 'ClosureTypeExamples class' category: #'LiveTyping-Playground'!
ClosureTypeExamples class
	instanceVariableNames: ''!

!classDefinition: #PerfomanceTest category: #'LiveTyping-Tests'!
Object subclass: #PerfomanceTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'PerfomanceTest class' category: #'LiveTyping-Tests'!
PerfomanceTest class
	instanceVariableNames: ''!

!classDefinition: #TypeInfoRootTestClass category: #'LiveTyping-Tests'!
Object subclass: #TypeInfoRootTestClass
	instanceVariableNames: 'ivroot'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'TypeInfoRootTestClass class' category: #'LiveTyping-Tests'!
TypeInfoRootTestClass class
	instanceVariableNames: ''!

!classDefinition: #TypeInfoSibling1TestClass category: #'LiveTyping-Tests'!
TypeInfoRootTestClass subclass: #TypeInfoSibling1TestClass
	instanceVariableNames: 'ivsibling1'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'TypeInfoSibling1TestClass class' category: #'LiveTyping-Tests'!
TypeInfoSibling1TestClass class
	instanceVariableNames: ''!

!classDefinition: #TypeInfoSibling2TestClass category: #'LiveTyping-Tests'!
TypeInfoRootTestClass subclass: #TypeInfoSibling2TestClass
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'TypeInfoSibling2TestClass class' category: #'LiveTyping-Tests'!
TypeInfoSibling2TestClass class
	instanceVariableNames: ''!

!classDefinition: #TypeCast category: #'LiveTyping-TypeChecking'!
Object subclass: #TypeCast
	instanceVariableNames: 'objetToCast'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'TypeCast class' category: #'LiveTyping-TypeChecking'!
TypeCast class
	instanceVariableNames: ''!

!classDefinition: #ManyTypesCast category: #'LiveTyping-TypeChecking'!
TypeCast subclass: #ManyTypesCast
	instanceVariableNames: 'typesToCastTo typesToReject'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'ManyTypesCast class' category: #'LiveTyping-TypeChecking'!
ManyTypesCast class
	instanceVariableNames: ''!

!classDefinition: #OneTypeCast category: #'LiveTyping-TypeChecking'!
TypeCast subclass: #OneTypeCast
	instanceVariableNames: 'typeToCastTo'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'OneTypeCast class' category: #'LiveTyping-TypeChecking'!
OneTypeCast class
	instanceVariableNames: ''!

!classDefinition: #EqualTypeCast category: #'LiveTyping-TypeChecking'!
OneTypeCast subclass: #EqualTypeCast
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'EqualTypeCast class' category: #'LiveTyping-TypeChecking'!
EqualTypeCast class
	instanceVariableNames: ''!

!classDefinition: #EqualTypeReject category: #'LiveTyping-TypeChecking'!
OneTypeCast subclass: #EqualTypeReject
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'EqualTypeReject class' category: #'LiveTyping-TypeChecking'!
EqualTypeReject class
	instanceVariableNames: ''!

!classDefinition: #IsKindOfTypeCast category: #'LiveTyping-TypeChecking'!
OneTypeCast subclass: #IsKindOfTypeCast
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'IsKindOfTypeCast class' category: #'LiveTyping-TypeChecking'!
IsKindOfTypeCast class
	instanceVariableNames: ''!

!classDefinition: #IsKindOfTypeReject category: #'LiveTyping-TypeChecking'!
OneTypeCast subclass: #IsKindOfTypeReject
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'IsKindOfTypeReject class' category: #'LiveTyping-TypeChecking'!
IsKindOfTypeReject class
	instanceVariableNames: ''!

!classDefinition: #TypeCastApplier category: #'LiveTyping-TypeChecking'!
Object subclass: #TypeCastApplier
	instanceVariableNames: 'receiverTypes'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'TypeCastApplier class' category: #'LiveTyping-TypeChecking'!
TypeCastApplier class
	instanceVariableNames: ''!

!classDefinition: #EffectiveTypeCastApplier category: #'LiveTyping-TypeChecking'!
TypeCastApplier subclass: #EffectiveTypeCastApplier
	instanceVariableNames: 'previous casts rejections'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'EffectiveTypeCastApplier class' category: #'LiveTyping-TypeChecking'!
EffectiveTypeCastApplier class
	instanceVariableNames: ''!

!classDefinition: #NoTypeCastApplier category: #'LiveTyping-TypeChecking'!
TypeCastApplier subclass: #NoTypeCastApplier
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'NoTypeCastApplier class' category: #'LiveTyping-TypeChecking'!
NoTypeCastApplier class
	instanceVariableNames: ''!

!classDefinition: #TypeCastApplierBuilder category: #'LiveTyping-TypeChecking'!
Object subclass: #TypeCastApplierBuilder
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'TypeCastApplierBuilder class' category: #'LiveTyping-TypeChecking'!
TypeCastApplierBuilder class
	instanceVariableNames: ''!

!classDefinition: #EffectiveTypeCastApplierBuilder category: #'LiveTyping-TypeChecking'!
TypeCastApplierBuilder subclass: #EffectiveTypeCastApplierBuilder
	instanceVariableNames: 'castingBlock rejectingBlock objectToCast afterMessageTypeCasts'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'EffectiveTypeCastApplierBuilder class' category: #'LiveTyping-TypeChecking'!
EffectiveTypeCastApplierBuilder class
	instanceVariableNames: ''!

!classDefinition: #IsKindOfManyTypeCastApplierBuilder category: #'LiveTyping-TypeChecking'!
EffectiveTypeCastApplierBuilder subclass: #IsKindOfManyTypeCastApplierBuilder
	instanceVariableNames: 'typesToCastTo typesToReject'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'IsKindOfManyTypeCastApplierBuilder class' category: #'LiveTyping-TypeChecking'!
IsKindOfManyTypeCastApplierBuilder class
	instanceVariableNames: ''!

!classDefinition: #OneTypeCastApplierBuilder category: #'LiveTyping-TypeChecking'!
EffectiveTypeCastApplierBuilder subclass: #OneTypeCastApplierBuilder
	instanceVariableNames: 'castType'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'OneTypeCastApplierBuilder class' category: #'LiveTyping-TypeChecking'!
OneTypeCastApplierBuilder class
	instanceVariableNames: ''!

!classDefinition: #EqualsTypeCastApplierBuilder category: #'LiveTyping-TypeChecking'!
OneTypeCastApplierBuilder subclass: #EqualsTypeCastApplierBuilder
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'EqualsTypeCastApplierBuilder class' category: #'LiveTyping-TypeChecking'!
EqualsTypeCastApplierBuilder class
	instanceVariableNames: ''!

!classDefinition: #IsKindOfTypeCastApplierBuilder category: #'LiveTyping-TypeChecking'!
OneTypeCastApplierBuilder subclass: #IsKindOfTypeCastApplierBuilder
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'IsKindOfTypeCastApplierBuilder class' category: #'LiveTyping-TypeChecking'!
IsKindOfTypeCastApplierBuilder class
	instanceVariableNames: ''!

!classDefinition: #NoTypeCastApplierBuilder category: #'LiveTyping-TypeChecking'!
TypeCastApplierBuilder subclass: #NoTypeCastApplierBuilder
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'NoTypeCastApplierBuilder class' category: #'LiveTyping-TypeChecking'!
NoTypeCastApplierBuilder class
	instanceVariableNames: ''!

!classDefinition: #TypeChecker category: #'LiveTyping-TypeChecking'!
Object subclass: #TypeChecker
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'TypeChecker class' category: #'LiveTyping-TypeChecking'!
TypeChecker class
	instanceVariableNames: ''!

!classDefinition: #ManyMethodsTypeChecker category: #'LiveTyping-TypeChecking'!
TypeChecker subclass: #ManyMethodsTypeChecker
	instanceVariableNames: 'methodsToCheck typeCheckers'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'ManyMethodsTypeChecker class' category: #'LiveTyping-TypeChecking'!
ManyMethodsTypeChecker class
	instanceVariableNames: ''!

!classDefinition: #MethodTypeChecker category: #'LiveTyping-TypeChecking'!
TypeChecker subclass: #MethodTypeChecker
	instanceVariableNames: 'method errors warnings problems'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'MethodTypeChecker class' category: #'LiveTyping-TypeChecking'!
MethodTypeChecker class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckingProblemToMethodReferenceAdapter category: #'LiveTyping-TypeChecking'!
Object subclass: #TypeCheckingProblemToMethodReferenceAdapter
	instanceVariableNames: 'typeCheckingProblem prefix'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'TypeCheckingProblemToMethodReferenceAdapter class' category: #'LiveTyping-TypeChecking'!
TypeCheckingProblemToMethodReferenceAdapter class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckingResult category: #'LiveTyping-TypeChecking'!
Object subclass: #TypeCheckingResult
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'TypeCheckingResult class' category: #'LiveTyping-TypeChecking'!
TypeCheckingResult class
	instanceVariableNames: ''!

!classDefinition: #MethodNotAnnotatingTypesProblem category: #'LiveTyping-TypeChecking'!
TypeCheckingResult subclass: #MethodNotAnnotatingTypesProblem
	instanceVariableNames: 'method'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'MethodNotAnnotatingTypesProblem class' category: #'LiveTyping-TypeChecking'!
MethodNotAnnotatingTypesProblem class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckingError category: #'LiveTyping-TypeChecking'!
TypeCheckingResult subclass: #TypeCheckingError
	instanceVariableNames: 'method messageNode notImplemented methodNode'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'TypeCheckingError class' category: #'LiveTyping-TypeChecking'!
TypeCheckingError class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckingIssue category: #'LiveTyping-TypeChecking'!
TypeCheckingResult subclass: #TypeCheckingIssue
	instanceVariableNames: 'method messageNode reason methodNode'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'TypeCheckingIssue class' category: #'LiveTyping-TypeChecking'!
TypeCheckingIssue class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckingProblem category: #'LiveTyping-TypeChecking'!
TypeCheckingIssue subclass: #TypeCheckingProblem
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'TypeCheckingProblem class' category: #'LiveTyping-TypeChecking'!
TypeCheckingProblem class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckingWarning category: #'LiveTyping-TypeChecking'!
TypeCheckingIssue subclass: #TypeCheckingWarning
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'TypeCheckingWarning class' category: #'LiveTyping-TypeChecking'!
TypeCheckingWarning class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckerTestMethods category: #'LiveTyping-TypeChecking-Tests'!
Object subclass: #TypeCheckerTestMethods
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking-Tests'!
!classDefinition: 'TypeCheckerTestMethods class' category: #'LiveTyping-TypeChecking-Tests'!
TypeCheckerTestMethods class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckerDragon category: #'LiveTyping-TypeCheckingDragon'!
Object subclass: #TypeCheckerDragon
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeCheckingDragon'!
!classDefinition: 'TypeCheckerDragon class' category: #'LiveTyping-TypeCheckingDragon'!
TypeCheckerDragon class
	instanceVariableNames: ''!

!classDefinition: #ManyMethodsTypeCheckerDragon category: #'LiveTyping-TypeCheckingDragon'!
TypeCheckerDragon subclass: #ManyMethodsTypeCheckerDragon
	instanceVariableNames: 'methodsToCheck typeCheckers'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeCheckingDragon'!
!classDefinition: 'ManyMethodsTypeCheckerDragon class' category: #'LiveTyping-TypeCheckingDragon'!
ManyMethodsTypeCheckerDragon class
	instanceVariableNames: ''!

!classDefinition: #MethodTypeCheckerDragon category: #'LiveTyping-TypeCheckingDragon'!
TypeCheckerDragon subclass: #MethodTypeCheckerDragon
	instanceVariableNames: 'compiledMethod issues'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeCheckingDragon'!
!classDefinition: 'MethodTypeCheckerDragon class' category: #'LiveTyping-TypeCheckingDragon'!
MethodTypeCheckerDragon class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckingDragonIssue category: #'LiveTyping-TypeCheckingDragon'!
Object subclass: #TypeCheckingDragonIssue
	instanceVariableNames: 'compiledMethod'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeCheckingDragon'!
!classDefinition: 'TypeCheckingDragonIssue class' category: #'LiveTyping-TypeCheckingDragon'!
TypeCheckingDragonIssue class
	instanceVariableNames: ''!

!classDefinition: #MethodNotAnnotatingTypesIssue category: #'LiveTyping-TypeCheckingDragon'!
TypeCheckingDragonIssue subclass: #MethodNotAnnotatingTypesIssue
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeCheckingDragon'!
!classDefinition: 'MethodNotAnnotatingTypesIssue class' category: #'LiveTyping-TypeCheckingDragon'!
MethodNotAnnotatingTypesIssue class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckingDragonMessageSendIssue category: #'LiveTyping-TypeCheckingDragon'!
TypeCheckingDragonIssue subclass: #TypeCheckingDragonMessageSendIssue
	instanceVariableNames: 'messageNode methodNode'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeCheckingDragon'!
!classDefinition: 'TypeCheckingDragonMessageSendIssue class' category: #'LiveTyping-TypeCheckingDragon'!
TypeCheckingDragonMessageSendIssue class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckingDragonError category: #'LiveTyping-TypeCheckingDragon'!
TypeCheckingDragonMessageSendIssue subclass: #TypeCheckingDragonError
	instanceVariableNames: 'notImplemented'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeCheckingDragon'!
!classDefinition: 'TypeCheckingDragonError class' category: #'LiveTyping-TypeCheckingDragon'!
TypeCheckingDragonError class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckingDragonIncompleteInformation category: #'LiveTyping-TypeCheckingDragon'!
TypeCheckingDragonMessageSendIssue subclass: #TypeCheckingDragonIncompleteInformation
	instanceVariableNames: 'description'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeCheckingDragon'!
!classDefinition: 'TypeCheckingDragonIncompleteInformation class' category: #'LiveTyping-TypeCheckingDragon'!
TypeCheckingDragonIncompleteInformation class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckingDragonWarning category: #'LiveTyping-TypeCheckingDragon'!
TypeCheckingDragonMessageSendIssue subclass: #TypeCheckingDragonWarning
	instanceVariableNames: 'reason'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeCheckingDragon'!
!classDefinition: 'TypeCheckingDragonWarning class' category: #'LiveTyping-TypeCheckingDragon'!
TypeCheckingDragonWarning class
	instanceVariableNames: ''!

!classDefinition: #ManyTypeCheckerDragonTestMethods category: #'LiveTyping-TypeCheckingDragon-Tests'!
Object subclass: #ManyTypeCheckerDragonTestMethods
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeCheckingDragon-Tests'!
!classDefinition: 'ManyTypeCheckerDragonTestMethods class' category: #'LiveTyping-TypeCheckingDragon-Tests'!
ManyTypeCheckerDragonTestMethods class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckerDragonTestMethods category: #'LiveTyping-TypeCheckingDragon-Tests'!
Object subclass: #TypeCheckerDragonTestMethods
	instanceVariableNames: 'nilVariableWithNoType'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeCheckingDragon-Tests'!
!classDefinition: 'TypeCheckerDragonTestMethods class' category: #'LiveTyping-TypeCheckingDragon-Tests'!
TypeCheckerDragonTestMethods class
	instanceVariableNames: ''!

!classDefinition: #TypeCheckingResultWindow category: #'LiveTyping-TypeChecking'!
MethodSetWindow subclass: #TypeCheckingResultWindow
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking'!
!classDefinition: 'TypeCheckingResultWindow class' category: #'LiveTyping-TypeChecking'!
TypeCheckingResultWindow class
	instanceVariableNames: ''!

!classDefinition: #LiveTypingSmalltalkCompleter category: #LiveTyping!
SmalltalkCompleter subclass: #LiveTypingSmalltalkCompleter
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'LiveTypingSmalltalkCompleter class' category: #LiveTyping!
LiveTypingSmalltalkCompleter class
	instanceVariableNames: ''!

!classDefinition: #NotImplementedMethod category: #LiveTyping!
MethodReference subclass: #NotImplementedMethod
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'NotImplementedMethod class' category: #LiveTyping!
NotImplementedMethod class
	instanceVariableNames: ''!

!classDefinition: #PossibleSender category: #LiveTyping!
MethodReference subclass: #PossibleSender
	instanceVariableNames: 'possibleMessageSends'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping'!
!classDefinition: 'PossibleSender class' category: #LiveTyping!
PossibleSender class
	instanceVariableNames: ''!

!classDefinition: #PossibleMessageNodeReference category: #'LiveTyping-Refactoring'!
MessageNodeReference subclass: #PossibleMessageNodeReference
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Refactoring'!
!classDefinition: 'PossibleMessageNodeReference class' category: #'LiveTyping-Refactoring'!
PossibleMessageNodeReference class
	instanceVariableNames: ''!

!classDefinition: #ChangeKeywordsSelectorOrderWithActualScope category: #'LiveTyping-Refactoring'!
ChangeKeywordsSelectorOrder subclass: #ChangeKeywordsSelectorOrderWithActualScope
	instanceVariableNames: 'shouldChangePossibleMessageSends'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Refactoring'!
!classDefinition: 'ChangeKeywordsSelectorOrderWithActualScope class' category: #'LiveTyping-Refactoring'!
ChangeKeywordsSelectorOrderWithActualScope class
	instanceVariableNames: ''!

!classDefinition: #RenameSelectorWithActualScope category: #'LiveTyping-Refactoring'!
RenameSelector subclass: #RenameSelectorWithActualScope
	instanceVariableNames: 'shouldChangePossibleMessageSends'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Refactoring'!
!classDefinition: 'RenameSelectorWithActualScope class' category: #'LiveTyping-Refactoring'!
RenameSelectorWithActualScope class
	instanceVariableNames: ''!

!classDefinition: #AddParameterWithActualScope category: #'LiveTyping-Refactoring'!
AddParameter subclass: #AddParameterWithActualScope
	instanceVariableNames: 'shouldChangePossibleMessageSends'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Refactoring'!
!classDefinition: 'AddParameterWithActualScope class' category: #'LiveTyping-Refactoring'!
AddParameterWithActualScope class
	instanceVariableNames: ''!

!classDefinition: #RemoveParameterWithActualScope category: #'LiveTyping-Refactoring'!
RemoveParameter subclass: #RemoveParameterWithActualScope
	instanceVariableNames: 'shouldChangePossibleMessageSends'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Refactoring'!
!classDefinition: 'RemoveParameterWithActualScope class' category: #'LiveTyping-Refactoring'!
RemoveParameterWithActualScope class
	instanceVariableNames: ''!

!classDefinition: #ExtractAsParameterWithActualScope category: #'LiveTyping-Refactoring'!
ExtractAsParameter subclass: #ExtractAsParameterWithActualScope
	instanceVariableNames: 'shouldChangePossibleMessageSends'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Refactoring'!
!classDefinition: 'ExtractAsParameterWithActualScope class' category: #'LiveTyping-Refactoring'!
ExtractAsParameterWithActualScope class
	instanceVariableNames: ''!

!classDefinition: #InlineMethodWithActualScope category: #'LiveTyping-Refactoring'!
InlineMethod subclass: #InlineMethodWithActualScope
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Refactoring'!
!classDefinition: 'InlineMethodWithActualScope class' category: #'LiveTyping-Refactoring'!
InlineMethodWithActualScope class
	instanceVariableNames: ''!

!classDefinition: #AddParameterWithActualScopeApplier category: #'LiveTyping-Refactoring'!
AddParameterApplier subclass: #AddParameterWithActualScopeApplier
	instanceVariableNames: 'messageNode selectedSelector'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Refactoring'!
!classDefinition: 'AddParameterWithActualScopeApplier class' category: #'LiveTyping-Refactoring'!
AddParameterWithActualScopeApplier class
	instanceVariableNames: ''!

!classDefinition: #ExtractAsParameterWithActualScopeApplier category: #'LiveTyping-Refactoring'!
ExtractAsParameterApplier subclass: #ExtractAsParameterWithActualScopeApplier
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Refactoring'!
!classDefinition: 'ExtractAsParameterWithActualScopeApplier class' category: #'LiveTyping-Refactoring'!
ExtractAsParameterWithActualScopeApplier class
	instanceVariableNames: ''!

!classDefinition: #ChangeKeywordsSelectorOrderWithActualScopeApplier category: #'LiveTyping-Refactoring'!
ChangeKeywordsSelectorOrderApplier subclass: #ChangeKeywordsSelectorOrderWithActualScopeApplier
	instanceVariableNames: 'messageNode selectedSelector'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Refactoring'!
!classDefinition: 'ChangeKeywordsSelectorOrderWithActualScopeApplier class' category: #'LiveTyping-Refactoring'!
ChangeKeywordsSelectorOrderWithActualScopeApplier class
	instanceVariableNames: ''!

!classDefinition: #RenameSelectorWithActualScopeApplier category: #'LiveTyping-Refactoring'!
RenameSelectorApplier subclass: #RenameSelectorWithActualScopeApplier
	instanceVariableNames: 'messageNode selectedSelector'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Refactoring'!
!classDefinition: 'RenameSelectorWithActualScopeApplier class' category: #'LiveTyping-Refactoring'!
RenameSelectorWithActualScopeApplier class
	instanceVariableNames: ''!

!classDefinition: #MoveToInstanceOrClassMethodWithActualScopeApplier category: #'LiveTyping-Refactoring'!
MoveToInstanceOrClassMethodApplier subclass: #MoveToInstanceOrClassMethodWithActualScopeApplier
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Refactoring'!
!classDefinition: 'MoveToInstanceOrClassMethodWithActualScopeApplier class' category: #'LiveTyping-Refactoring'!
MoveToInstanceOrClassMethodWithActualScopeApplier class
	instanceVariableNames: ''!

!classDefinition: #RemoveParameterWithActualScopeApplier category: #'LiveTyping-Refactoring'!
RemoveParameterApplier subclass: #RemoveParameterWithActualScopeApplier
	instanceVariableNames: 'messageNode selectedSelector'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Refactoring'!
!classDefinition: 'RemoveParameterWithActualScopeApplier class' category: #'LiveTyping-Refactoring'!
RemoveParameterWithActualScopeApplier class
	instanceVariableNames: ''!

!classDefinition: #InlineMethodWithActualScopeApplier category: #'LiveTyping-Refactoring'!
InlineMethodApplier subclass: #InlineMethodWithActualScopeApplier
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Refactoring'!
!classDefinition: 'InlineMethodWithActualScopeApplier class' category: #'LiveTyping-Refactoring'!
InlineMethodWithActualScopeApplier class
	instanceVariableNames: ''!

!classDefinition: #InstanceVariableTypeInfoTest category: #'LiveTyping-Tests'!
DynamicallyCodeCreatingTest subclass: #InstanceVariableTypeInfoTest
	instanceVariableNames: 'iv1'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'InstanceVariableTypeInfoTest class' category: #'LiveTyping-Tests'!
InstanceVariableTypeInfoTest class
	instanceVariableNames: ''!

!classDefinition: #MethodVariableTypeInfoTest category: #'LiveTyping-Tests'!
DynamicallyCodeCreatingTest subclass: #MethodVariableTypeInfoTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'MethodVariableTypeInfoTest class' category: #'LiveTyping-Tests'!
MethodVariableTypeInfoTest class
	instanceVariableNames: ''!

!classDefinition: #ReturnTypeInfoTest category: #'LiveTyping-Tests'!
DynamicallyCodeCreatingTest subclass: #ReturnTypeInfoTest
	instanceVariableNames: 'iv1 iv2'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'ReturnTypeInfoTest class' category: #'LiveTyping-Tests'!
ReturnTypeInfoTest class
	instanceVariableNames: ''!

!classDefinition: #AddParameterWithActualScopeTest category: #'LiveTyping-Tests'!
RefactoringTest subclass: #AddParameterWithActualScopeTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'AddParameterWithActualScopeTest class' category: #'LiveTyping-Tests'!
AddParameterWithActualScopeTest class
	instanceVariableNames: ''!

!classDefinition: #ExtractAsParameterWithActualScopeTest category: #'LiveTyping-Tests'!
RefactoringTest subclass: #ExtractAsParameterWithActualScopeTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'ExtractAsParameterWithActualScopeTest class' category: #'LiveTyping-Tests'!
ExtractAsParameterWithActualScopeTest class
	instanceVariableNames: ''!

!classDefinition: #InlineMethodWithActualScopeApplierTest category: #'LiveTyping-Tests'!
RefactoringTest subclass: #InlineMethodWithActualScopeApplierTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'InlineMethodWithActualScopeApplierTest class' category: #'LiveTyping-Tests'!
InlineMethodWithActualScopeApplierTest class
	instanceVariableNames: ''!

!classDefinition: #InlineMethodWithActualScopeTest category: #'LiveTyping-Tests'!
RefactoringTest subclass: #InlineMethodWithActualScopeTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'InlineMethodWithActualScopeTest class' category: #'LiveTyping-Tests'!
InlineMethodWithActualScopeTest class
	instanceVariableNames: ''!

!classDefinition: #MoveToInstanceOrClassMethodInActualScopeTest category: #'LiveTyping-Tests'!
RefactoringTest subclass: #MoveToInstanceOrClassMethodInActualScopeTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'MoveToInstanceOrClassMethodInActualScopeTest class' category: #'LiveTyping-Tests'!
MoveToInstanceOrClassMethodInActualScopeTest class
	instanceVariableNames: ''!

!classDefinition: #RemoveParameterWithActualScopeTest category: #'LiveTyping-Tests'!
RefactoringTest subclass: #RemoveParameterWithActualScopeTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'RemoveParameterWithActualScopeTest class' category: #'LiveTyping-Tests'!
RemoveParameterWithActualScopeTest class
	instanceVariableNames: ''!

!classDefinition: #RenameSelectorWithActualScopeTest category: #'LiveTyping-Tests'!
RefactoringTest subclass: #RenameSelectorWithActualScopeTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'RenameSelectorWithActualScopeTest class' category: #'LiveTyping-Tests'!
RenameSelectorWithActualScopeTest class
	instanceVariableNames: ''!

!classDefinition: #TypesWithContextAppliersTest category: #'LiveTyping-ContextAppliers-Tests'!
TestCase subclass: #TypesWithContextAppliersTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-ContextAppliers-Tests'!
!classDefinition: 'TypesWithContextAppliersTest class' category: #'LiveTyping-ContextAppliers-Tests'!
TypesWithContextAppliersTest class
	instanceVariableNames: ''!

!classDefinition: #ActualImplementorsTest category: #'LiveTyping-Tests'!
TestCase subclass: #ActualImplementorsTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'ActualImplementorsTest class' category: #'LiveTyping-Tests'!
ActualImplementorsTest class
	instanceVariableNames: ''!

!classDefinition: #ActualScopeRefactoringTest category: #'LiveTyping-Tests'!
TestCase subclass: #ActualScopeRefactoringTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'ActualScopeRefactoringTest class' category: #'LiveTyping-Tests'!
ActualScopeRefactoringTest class
	instanceVariableNames: ''!

!classDefinition: #ActualSendersTest category: #'LiveTyping-Tests'!
TestCase subclass: #ActualSendersTest
	instanceVariableNames: 'v1'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'ActualSendersTest class' category: #'LiveTyping-Tests'!
ActualSendersTest class
	instanceVariableNames: ''!

!classDefinition: #AdditionalMethodStateTest category: #'LiveTyping-Tests'!
TestCase subclass: #AdditionalMethodStateTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'AdditionalMethodStateTest class' category: #'LiveTyping-Tests'!
AdditionalMethodStateTest class
	instanceVariableNames: ''!

!classDefinition: #AutoCompleterDocumentationTest category: #'LiveTyping-Tests'!
TestCase subclass: #AutoCompleterDocumentationTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'AutoCompleterDocumentationTest class' category: #'LiveTyping-Tests'!
AutoCompleterDocumentationTest class
	instanceVariableNames: ''!

!classDefinition: #BalloonTypeInfoTest category: #'LiveTyping-Tests'!
TestCase subclass: #BalloonTypeInfoTest
	instanceVariableNames: 'storedObject'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'BalloonTypeInfoTest class' category: #'LiveTyping-Tests'!
BalloonTypeInfoTest class
	instanceVariableNames: ''!

!classDefinition: #BrowseActualSelectorsTest category: #'LiveTyping-Tests'!
TestCase subclass: #BrowseActualSelectorsTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'BrowseActualSelectorsTest class' category: #'LiveTyping-Tests'!
BrowseActualSelectorsTest class
	instanceVariableNames: ''!

!classDefinition: #ClosureVariablesTest category: #'LiveTyping-Tests'!
TestCase subclass: #ClosureVariablesTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'ClosureVariablesTest class' category: #'LiveTyping-Tests'!
ClosureVariablesTest class
	instanceVariableNames: ''!

!classDefinition: #DynamicTypesTest category: #'LiveTyping-Tests'!
TestCase subclass: #DynamicTypesTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'DynamicTypesTest class' category: #'LiveTyping-Tests'!
DynamicTypesTest class
	instanceVariableNames: ''!

!classDefinition: #InstanceVariablesTypesTest category: #'LiveTyping-Tests'!
TestCase subclass: #InstanceVariablesTypesTest
	instanceVariableNames: 'instVar1 instVar2 instVar3 instVar4'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'InstanceVariablesTypesTest class' category: #'LiveTyping-Tests'!
InstanceVariablesTypesTest class
	instanceVariableNames: ''!

!classDefinition: #LiveTypeTest category: #'LiveTyping-Tests'!
TestCase subclass: #LiveTypeTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'LiveTypeTest class' category: #'LiveTyping-Tests'!
LiveTypeTest class
	instanceVariableNames: ''!

!classDefinition: #LiveTypingCodeSimulationTest category: #'LiveTyping-Tests'!
TestCase subclass: #LiveTypingCodeSimulationTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'LiveTypingCodeSimulationTest class' category: #'LiveTyping-Tests'!
LiveTypingCodeSimulationTest class
	instanceVariableNames: ''!

!classDefinition: #MethodNotAnnotatingTypesTest category: #'LiveTyping-Tests'!
TestCase subclass: #MethodNotAnnotatingTypesTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'MethodNotAnnotatingTypesTest class' category: #'LiveTyping-Tests'!
MethodNotAnnotatingTypesTest class
	instanceVariableNames: ''!

!classDefinition: #NotImplementedMethodTest category: #'LiveTyping-Tests'!
TestCase subclass: #NotImplementedMethodTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'NotImplementedMethodTest class' category: #'LiveTyping-Tests'!
NotImplementedMethodTest class
	instanceVariableNames: ''!

!classDefinition: #ParseNodeLiveTypeTest category: #'LiveTyping-Tests'!
TestCase subclass: #ParseNodeLiveTypeTest
	instanceVariableNames: 'storedObject'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'ParseNodeLiveTypeTest class' category: #'LiveTyping-Tests'!
ParseNodeLiveTypeTest class
	instanceVariableNames: ''!

!classDefinition: #ParseNodeTypesDisplayTest category: #'LiveTyping-Tests'!
TestCase subclass: #ParseNodeTypesDisplayTest
	instanceVariableNames: 'storedObject'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'ParseNodeTypesDisplayTest class' category: #'LiveTyping-Tests'!
ParseNodeTypesDisplayTest class
	instanceVariableNames: ''!

!classDefinition: #PossibleSenderTest category: #'LiveTyping-Tests'!
TestCase subclass: #PossibleSenderTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'PossibleSenderTest class' category: #'LiveTyping-Tests'!
PossibleSenderTest class
	instanceVariableNames: ''!

!classDefinition: #VariableTypeInfoTest category: #'LiveTyping-Tests'!
TestCase subclass: #VariableTypeInfoTest
	instanceVariableNames: 'instVar1 instVar2 instVar3 instVar4'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'VariableTypeInfoTest class' category: #'LiveTyping-Tests'!
VariableTypeInfoTest class
	instanceVariableNames: ''!

!classDefinition: #ManyMethodsTypeCheckerTest category: #'LiveTyping-TypeChecking-Tests'!
TestCase subclass: #ManyMethodsTypeCheckerTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking-Tests'!
!classDefinition: 'ManyMethodsTypeCheckerTest class' category: #'LiveTyping-TypeChecking-Tests'!
ManyMethodsTypeCheckerTest class
	instanceVariableNames: ''!

!classDefinition: #MethodTypeCheckerTest category: #'LiveTyping-TypeChecking-Tests'!
TestCase subclass: #MethodTypeCheckerTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeChecking-Tests'!
!classDefinition: 'MethodTypeCheckerTest class' category: #'LiveTyping-TypeChecking-Tests'!
MethodTypeCheckerTest class
	instanceVariableNames: ''!

!classDefinition: #ManyMethodsTypeCheckerDragonTest category: #'LiveTyping-TypeCheckingDragon-Tests'!
TestCase subclass: #ManyMethodsTypeCheckerDragonTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeCheckingDragon-Tests'!
!classDefinition: 'ManyMethodsTypeCheckerDragonTest class' category: #'LiveTyping-TypeCheckingDragon-Tests'!
ManyMethodsTypeCheckerDragonTest class
	instanceVariableNames: ''!

!classDefinition: #MethodTypeCheckerDragonTest category: #'LiveTyping-TypeCheckingDragon-Tests'!
TestCase subclass: #MethodTypeCheckerDragonTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-TypeCheckingDragon-Tests'!
!classDefinition: 'MethodTypeCheckerDragonTest class' category: #'LiveTyping-TypeCheckingDragon-Tests'!
MethodTypeCheckerDragonTest class
	instanceVariableNames: ''!

!classDefinition: #LiveTypingSmalltalkCompleterTest category: #'LiveTyping-Tests'!
SmalltalkCompleterTest subclass: #LiveTypingSmalltalkCompleterTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LiveTyping-Tests'!
!classDefinition: 'LiveTypingSmalltalkCompleterTest class' category: #'LiveTyping-Tests'!
LiveTypingSmalltalkCompleterTest class
	instanceVariableNames: ''!


!ParseNodeContextAdaptedVisitor commentStamp: '<historical>'!
I visit the nodes of a method keeping up to date the context applier of the block being visited.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!ContextAppliersMethodVisitor commentStamp: '<historical>'!
I answer the live type a node of a method has inside one of the blocks of the method or at one of its statements, as the conditions that guard that place leave it.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!TypeCheckerDragonMethodVisitor commentStamp: '<historical>'!
I visit the messages a method sends and add an issue for each one that a type of its receiver does not understand. The type of the receiver is the one the context of the message leaves it.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!TypeContextApplier commentStamp: '<historical>'!
I know how a condition narrows the types of the objects it is about, inside the block that the condition guards. Context appliers are chained: each one knows the previous one, and the chain ends in a GeneralContextApplier.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!CastingRejectingContextApplier commentStamp: '<historical>'!
I am a context that either casts the object of my condition to a type or rejects that type from the ones it had, depending on the branch of the condition I am the context of.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!EqualsClassTypeContextApplier commentStamp: '<historical>'!
I am the context of a block guarded by the comparison of the class of an object with a class, as in: anObject class = String ifTrue: [ ... ]

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!IsKindOfTypeContextApplier commentStamp: '<historical>'!
I am the context of a block guarded by asking an object whether it is a kind of a class, as in: (anObject isKindOf: Collection) ifTrue: [ ... ]. Casting keeps the types the object had that are that class or inherit from it, and rejecting takes them away.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!IsTypeMessageContextApplier commentStamp: '<historical>'!
I am the context of a block guarded by a unary message sent to an object, as in: anObject isString ifTrue: [ ... ]. I look at how each type the object had answers that message: casting keeps the types that can answer true and rejecting the ones that can answer false, so a type that answers with a literal boolean is left out of one of the branches. When no type the object had can answer true, the object is cast to the classes whose method answers true.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!EqualsToLiteralContextApplier commentStamp: '<historical>'!
I am the context of a block guarded by the comparison of an object with a literal, as in: anObject = 5 ifTrue: [ ... ]. Where they are equal the object has the type of the literal; where they are not, nothing is known, so its types are the ones it had.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!GeneralContextApplier commentStamp: '<historical>'!
I am the context of the code no condition guards: the live type of a node is the one LiveTyping collected for it.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!LogicalContextApplier commentStamp: '<historical>'!
I am the context of a block guarded by several conditions joined with and: or with or:. I hold the context of each condition and ask all of them for the type of a node; my subclasses say how those types are combined.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!ConjunctionContextApplier commentStamp: '<historical>'!
I am the context of a block that is reached when all of several conditions hold, as in: (anObject notNil and: [ anObject isString ]) ifTrue: [ ... ]. The type I give a node has the classes that the context of every condition gives it.

I come from the LogicalContextApplier of TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!DisjunctionContextApplier commentStamp: '<historical>'!
I am the context of a block that is reached when any of several conditions holds, as in: (anObject isString or: [ anObject isSymbol ]) ifTrue: [ ... ]. The type I give a node has the classes of the types that the context of each condition gives it.

I come from the LogicalContextApplier of TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!ContextAppliersTestTopClass commentStamp: '<historical>'!
I am test data of TypesWithContextAppliersTest: the top of a hierarchy whose classes answer isSomeTypeMessage differently. I answer true.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!ContextAppliersTestLeafClassB commentStamp: '<historical>'!
I am test data of TypesWithContextAppliersTest: I inherit answering true to isSomeTypeMessage.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!ContextAppliersTestMiddleClassA commentStamp: '<historical>'!
I am test data of TypesWithContextAppliersTest: I answer false to isSomeTypeMessage, which my superclass answers true to.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!ContextAppliersTestLeafClassA commentStamp: '<historical>'!
I am test data of TypesWithContextAppliersTest: I inherit answering false to isSomeTypeMessage.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!TypesWithContextAppliersTestMethods commentStamp: '<historical>'!
I hold the example methods TypesWithContextAppliersTest asks the types of.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!TypeCheckerDragon commentStamp: '<historical>'!
I am a type checker: once valued, I answer the errors, the warnings and the alerts I found. My subclasses say what they check.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!ManyMethodsTypeCheckerDragon commentStamp: '<historical>'!
I type check many methods, such as the ones of a class, and answer the issues of all of them.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!MethodTypeCheckerDragon commentStamp: '<historical>'!
I type check a method: I look at each message it sends and report an issue when a type its receiver can have does not understand it. The types are the ones LiveTyping collected, as the conditions of the method leave them where the message is sent.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!TypeCheckingDragonIssue commentStamp: '<historical>'!
I am something the type checker found in a method. My subclasses say whether they are an error, a warning or an alert.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!MethodNotAnnotatingTypesIssue commentStamp: '<historical>'!
I am the issue the type checker reports for a method that is not annotating types, which can not be type checked.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!TypeCheckingDragonMessageSendIssue commentStamp: '<historical>'!
I am an issue the type checker found in a message send of a method.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!TypeCheckingDragonError commentStamp: '<historical>'!
I am the issue the type checker reports for a message that some of the types its receiver can have do not understand.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!TypeCheckingDragonIncompleteInformation commentStamp: '<historical>'!
I am the issue the type checker reports for a message whose receiver nothing can be said about, because no types were collected for it or because what it depends on has no return types.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!TypeCheckingDragonWarning commentStamp: '<historical>'!
I am the issue the type checker reports for a message whose receiver could not be given a type, with the reason.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!ManyTypeCheckerDragonTestMethods commentStamp: '<historical>'!
I hold the example methods ManyMethodsTypeCheckerDragonTest type checks.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!TypeCheckerDragonTestMethods commentStamp: '<historical>'!
I hold the example methods MethodTypeCheckerDragonTest type checks.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!TypeCheckingResultWindow commentStamp: '<historical>'!
Morphic view for MessageSet models. See category 'GUI building'.!

!MoveToInstanceOrClassMethodWithActualScopeApplier commentStamp: '<historical>'!
I add the scopes LiveTyping saw to the ones MoveToInstanceOrClassMethodApplier asks: the senders that really sent the selector to an object of the class of the method, with or without the ones it could only guess at.!

!MoveToInstanceOrClassMethodInActualScopeTest commentStamp: '<historical>'!
I am the tests of moving a method between sides over the senders LiveTyping saw.!

!TypesWithContextAppliersTest commentStamp: '<historical>'!
I test the types the nodes of a method have inside the blocks its conditions guard.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!ManyMethodsTypeCheckerDragonTest commentStamp: '<historical>'!
I test the type checking of many methods at once.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!MethodTypeCheckerDragonTest commentStamp: '<historical>'!
I test the type checking of one method.

I come from TypeCheckerDragon, the thesis of Julián Gutiérrez Ostrovsky (Universidad de Buenos Aires, 2024), adapted to live types.!

!ActualMessageSendsCollector methodsFor: 'accessing' stamp: 'HAW 14/Mar/2019, 12:54:19 pm (UTC)'!
possibleMessageSends

	^possibleMessageSends ! !

!ActualMessageSendsCollector methodsFor: 'accessing' stamp: 'HAW 14/Mar/2019, 12:51:51 pm (UTC)'!
sureMessageSends

	^sureMessageSends! !

!ActualMessageSendsCollector methodsFor: 'visiting' stamp: 'HAW 14/Mar/2019, 7:41:47 pm (UTC)'!
visitMessageNode: aMessageNode

	(aMessageNode selector isNamed: sentSelector) ifTrue: [ self analizeMessageSend: aMessageNode ].

	^super visitMessageNode: aMessageNode
	! !

!ActualMessageSendsCollector methodsFor: 'visiting' stamp: 'HAW 10/Aug/2019, 4:11:51 pm (UTC)'!
visitMessageNodeInCascade: aMessageNode

	(aMessageNode selector isNamed: sentSelector) ifTrue: [ self analizeMessageSend: aMessageNode ].

	^super visitMessageNodeInCascade: aMessageNode
	! !

!ActualMessageSendsCollector methodsFor: 'initialization' stamp: 'HAW 14/Mar/2019, 7:34:13 pm (UTC)'!
initializeIn: toAnalizeCompiledMethod of: aSentCompiledMethod

	toAnalize := toAnalizeCompiledMethod.
	toAnalizeMethodClass := toAnalizeCompiledMethod methodClass.
	sent := aSentCompiledMethod.
	sentSelector := sent selector.
	sentMethodClass := sent methodClass.
	isToAnalizeInSuperclass := sentMethodClass includesBehavior: toAnalizeMethodClass.

	sureMessageSends := OrderedCollection new.
	possibleMessageSends := OrderedCollection new.! !

!ActualMessageSendsCollector methodsFor: 'testing' stamp: 'HAW 14/Mar/2019, 12:53:23 pm (UTC)'!
hasOnlySureMessageSends

	^sureMessageSends notEmpty and: [ possibleMessageSends isEmpty ]! !

!ActualMessageSendsCollector methodsFor: 'testing' stamp: 'HAW 14/Mar/2019, 12:55:02 pm (UTC)'!
hasPossibleMessageSends

	^ possibleMessageSends notEmpty! !

!ActualMessageSendsCollector methodsFor: 'testing' stamp: 'HAW 14/Mar/2019, 12:53:02 pm (UTC)'!
hasSureMessageSends

	^sureMessageSends notEmpty! !

!ActualMessageSendsCollector methodsFor: 'collecting' stamp: 'HAW 22/Dec/2026, 2:19:41 pm (UTC)'!
analizeMessageSend: aMessageNode

	 | receiverLiveType incompleteTypeInfoReasons |

	incompleteTypeInfoReasons := Set new.
	receiverLiveType := [ aMessageNode receiverOrCascadeReceiver
		liveTypeIn: toAnalize
		addingIncompleteTypeInfoTo: incompleteTypeInfoReasons ]
			on: MethodNotAnnotatingTypes
			do: [ :anError | EmptyLiveType new ].

	receiverLiveType classes isEmpty
		ifTrue: [ possibleMessageSends add: aMessageNode->(Array with: 'Could not get receiver''s type info') ]
		ifFalse: [
			"A method can have sure message sends and possible message sends!! - Hernan"
			(self isSureMessageSendFor: receiverLiveType) ifTrue: [ sureMessageSends add: aMessageNode ].
			incompleteTypeInfoReasons notEmpty ifTrue: [ possibleMessageSends add: aMessageNode->incompleteTypeInfoReasons ]]! !

!ActualMessageSendsCollector methodsFor: 'collecting' stamp: 'HAW 22/Dec/2026, 2:19:41 pm (UTC)'!
isSureMessageSendFor: aReceiverLiveType

	^(aReceiverLiveType canBeKindOf: sentMethodClass) or: [
		isToAnalizeInSuperclass and: [ aReceiverLiveType canBeMemberOf: toAnalizeMethodClass ] ]! !

!ActualMessageSendsCollector class methodsFor: 'instance creation' stamp: 'HAW 21/Oct/2018, 3:00:50 am (UTC)'!
in: toAnalizeCompiledMethod of: aSentCompiledMethod

	^self new initializeIn: toAnalizeCompiledMethod of: aSentCompiledMethod
! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'evaluating - private' stamp: 'HAW 2/Jan/2020, 7:39:50 pm (UTC)'!
addCompleteSureSendersToMessageList

	completeSureSenders ifNotEmpty: [

		sentImplementors ifNotEmpty: [
			numberOfTitles := 1.
			messageList add: (self methodReferenceForTitle: self allImplementorsTitle) ].

		messageList addAll: (completeSureSenders asSortedCollection: [ :left :right | left stringVersion < right stringVersion ]) ].
	! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'evaluating - private' stamp: 'HAW 2/Jan/2020, 7:27:57 pm (UTC)'!
addPartialSureSendersToMessageList

	(partialSureSenders keys asSortedCollection: [ :left :right | left size > right size ]) do: [ :implementors |
		numberOfTitles := numberOfTitles + 1.
		messageList add: (self methodReferenceTitleForImplementors: implementors).
		messageList addAll: ((partialSureSenders at: implementors)
			asSortedCollection: [ :left :right | left stringVersion < right stringVersion ]) ].
! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'evaluating - private' stamp: 'HAW 13/Mar/2019, 11:09:28 pm (UTC)'!
addPossibleSendersToMessageList

	possibleSenders notEmpty ifTrue: [
		numberOfTitles := numberOfTitles + 1.
		messageList add: (self methodReferenceForTitle: '-- Possible senders --').
		messageList addAll: (possibleSenders values asSortedCollection: [ :left :right | left stringVersion < right stringVersion ]) ].


! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'evaluating - private' stamp: 'HAW 13/Mar/2019, 10:03:30 pm (UTC)'!
addToCompleteSureSenders: aSenderInfo

	completeSureSenders add: aSenderInfo sender ! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'evaluating - private' stamp: 'HAW 13/Mar/2019, 10:05:22 pm (UTC)'!
addToPartialSureSenders: aSenderInfo

	| sureSendersOfPartialImplementors |

	sureSendersOfPartialImplementors := partialSureSenders at: aSenderInfo sureSenders ifAbsentPut: [ Set new ].
	sureSendersOfPartialImplementors add: aSenderInfo sender ! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'evaluating - private' stamp: 'HAW 2/Jan/2020, 7:27:42 pm (UTC)'!
addToPossibleSenders: aSenderInfo

	| possibleSender |

	possibleSender := possibleSenders
		at: aSenderInfo sender
		ifAbsentPut: [ PossibleSender in: aSenderInfo sender withPossibleMessageSends: #() ].

	aSenderInfo withPossibleMessageSendsDo: [:aPossibleMessageSend |
		possibleSender addPossibleMessageSends: aPossibleMessageSend ]! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'evaluating - private' stamp: 'HAW 18/Mar/2019, 4:34:27 pm (UTC)'!
calculatePossibleSendersOf: aSentImplementor from: aPossibleSenders

	| senderInfo |

	aPossibleSenders do: [ :aPossibleSender |
		senderInfo := sendersInfo at: aPossibleSender ifAbsentPut: [ SenderInfo of: aPossibleSender for: sentImplementors ].
		senderInfo addPossibleSender: aPossibleSender of: aSentImplementor ]! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'evaluating - private' stamp: 'HAW 13/Mar/2019, 9:51:51 pm (UTC)'!
calculateSendersInfo

	sendersInfo := Dictionary new.
	sentImplementors do: [ :aSentImplementor | self calculateSendersInfoOf: aSentImplementor ].

! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'evaluating - private' stamp: 'HAW 13/Mar/2019, 9:56:14 pm (UTC)'!
calculateSendersInfoOf: aSentImplementor

	| actualSenders |

	actualSenders := Smalltalk allActualSendersOn: aSentImplementor.

	self
		calculateSureSendersOf: aSentImplementor from: actualSenders first;
		calculatePossibleSendersOf: aSentImplementor from: actualSenders second.! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'evaluating - private' stamp: 'HAW 13/Mar/2019, 10:00:02 pm (UTC)'!
calculateSureSendersOf: aSentImplementor from: aSureSenders

	| senderInfo |

	aSureSenders do: [ :aMethodReference |
		senderInfo := sendersInfo at: aMethodReference ifAbsentPut: [ SenderInfo of: aMethodReference for: sentImplementors ].
		senderInfo addSureSenderOf: aSentImplementor. ].
! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'evaluating - private' stamp: 'HAW 13/Mar/2019, 10:10:07 pm (UTC)'!
createMessageList

	messageList := OrderedCollection new.
	numberOfTitles := 0.

	self
		addCompleteSureSendersToMessageList;
		addPartialSureSendersToMessageList;
		addPossibleSendersToMessageList

! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'evaluating - private' stamp: 'HAW 13/Mar/2019, 10:06:40 pm (UTC)'!
groupSenderByTypeFor: aSenderInfo

	aSenderInfo hasCompleteSureSenders ifTrue: [ self addToCompleteSureSenders: aSenderInfo ].
	aSenderInfo hasPartialSureSenders ifTrue: [ self addToPartialSureSenders: aSenderInfo ].
	aSenderInfo hasPossibleSenders ifTrue: [ self addToPossibleSenders: aSenderInfo ].


! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'evaluating - private' stamp: 'HAW 13/Mar/2019, 10:00:56 pm (UTC)'!
groupSendersByType

	completeSureSenders := Set new.
	partialSureSenders := Dictionary new.
	possibleSenders := Dictionary new.

	sendersInfo valuesDo: [ :aSenderInfo | self groupSenderByTypeFor: aSenderInfo ].
	! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'evaluating - private' stamp: 'HAW 13/Mar/2019, 11:00:45 pm (UTC)'!
methodReferenceForTitle: aTitle

	^ (MethodReference class: Object selector: ('_', numberOfTitles printString) asSymbol)
		stringVersion: aTitle;
		yourself! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'evaluating - private' stamp: 'HAW 13/Mar/2019, 11:03:24 pm (UTC)'!
methodReferenceTitleForImplementors: implementors

	^self methodReferenceForTitle: (self titleForImplementors: implementors)! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'evaluating' stamp: 'HAW 13/Mar/2019, 10:11:32 pm (UTC)'!
value

	self
		calculateSendersInfo;
		groupSendersByType;
		createMessageList ! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'initialization' stamp: 'HAW 13/Mar/2019, 10:39:17 pm (UTC)'!
initializeFor: aSentImplementors

	sentImplementors := aSentImplementors ! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'message list' stamp: 'HAW 13/Mar/2019, 10:14:03 pm (UTC)'!
messageList

	^messageList! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'message list' stamp: 'HAW 13/Mar/2019, 10:14:23 pm (UTC)'!
messageListSize

	^messageList size - numberOfTitles ! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'printing' stamp: 'HAW 2/Jan/2020, 7:39:20 pm (UTC)'!
allImplementorsTitle

	^String streamContents: [ :aStream |
		aStream nextPutAll: '-- Senders of '.
		self allImplementorsTitleOn: aStream.
		aStream nextPutAll: ' --'].! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'printing' stamp: 'HAW 2/Jan/2020, 7:45:36 pm (UTC)'!
allImplementorsTitleOn: aStream

	| sentImplementorsByIsValid |

	aStream nextPutAll: sentImplementors anyOne selector.
	sentImplementorsByIsValid := sentImplementors groupBy: [ :anImplementor | anImplementor isValid ].

	self
		allValidImplementorsTitleOn: aStream from: sentImplementorsByIsValid;
		allInvalidImplementorsTitleOn: aStream from: sentImplementorsByIsValid.
		! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'printing' stamp: 'HAW 29/Jul/2026, 10:16:37 pm (UTC)'!
allInvalidImplementorsTitleOn: aStream from: sentImplementorsByIsValid

	sentImplementorsByIsValid
		at: false
		ifPresent: [ :notImplemented |
			aStream
				nextPutAll: ' and' if: (sentImplementorsByIsValid includesKey: true);
				nextPutAll: ' not implemented in ';
				nextPutAll: notImplemented asCommaSeparated: [ :aNotImplementor |
					aStream print: aNotImplementor methodClass ]]
		ifAbsent: [].! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'printing' stamp: 'HAW 2/Jan/2020, 7:45:07 pm (UTC)'!
allValidImplementorsTitleOn: aStream from: sentImplementorsByIsValid

	sentImplementorsByIsValid
		at: true
		ifPresent: [ :implemented |
			aStream
				nextPutAll: ' implemented in ';
				nextPutAll: implemented asCommaSeparated: [ :anImplementor |
					aStream print: anImplementor methodClass ]]
		ifAbsent: [].
! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'printing' stamp: 'HAW 22/Dec/2026, 12:16:00 am (UTC)'!
label

	^String streamContents: [ :aStream |
		self messageListSize > 1 ifTrue: [
			aStream
				nextPut: $[;
				print: self messageListSize;
				nextPutAll: '] ' ].
		aStream nextPutAll: 'Actual Senders of '.
		self allImplementorsTitleOn: aStream ]! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'printing' stamp: 'HAW 13/Mar/2019, 10:16:10 pm (UTC)'!
sentImplementorsAsString

	| sentImplementorsClassNames |

	sentImplementorsClassNames := sentImplementors collect: [:aSentImplementor | aSentImplementor methodClass name ].

	^sentImplementorsClassNames asCommaStringAnd
! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'printing' stamp: 'HAW 2/Jan/2020, 7:34:49 pm (UTC)'!
titleForImplementors: implementors

	^String streamContents: [ :stream |
		stream
			nextPutAll: '-- Senders of ';
			nextPutAll: implementors asCommaSeparated: [ :aMethod | aMethod printClassAndSelectorOn: stream ];
			nextPutAll: ' --' ]! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'sent implementors' stamp: 'HAW 22/Dec/2026, 12:16:00 am (UTC)'!
notImplementedClassNames

	^(sentImplementors reject: [ :anImplementor | anImplementor isValid ])
		collect: [ :aNotImplementedMethod | aNotImplementedMethod methodClass name ]! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'sent implementors' stamp: 'HAW 22/Dec/2026, 12:11:39 am (UTC)'!
sentImplementors

	^sentImplementors! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'sent implementors' stamp: 'HAW 22/Dec/2026, 12:16:00 am (UTC)'!
sentImplementorsClasses

	^sentImplementors collect: [ :anImplementor | anImplementor methodClass ]! !

!MultiImplementorsActualMessageSendsCollector methodsFor: 'sent implementors' stamp: 'HAW 22/Dec/2026, 12:16:00 am (UTC)'!
sentSelector

	^sentImplementors anyOne selector! !

!MultiImplementorsActualMessageSendsCollector class methodsFor: 'instance creation' stamp: 'HAW 13/Mar/2019, 10:40:28 pm (UTC)'!
for: sentImplementors

	^self new initializeFor: sentImplementors ! !

!MultiImplementorsActualMessageSendsCollector class methodsFor: 'instance creation' stamp: 'HAW 22/Dec/2026, 12:13:16 am (UTC)'!
of: aSentSelector sentTo: aLiveType

	| sentImplementors |

	sentImplementors := (aLiveType classesToFindSendersOf: aSentSelector) collect: [ :aClass |
		aClass
			lookupSelector: aSentSelector
			ifAbsent: [ NotImplementedMethod class: aClass selector: aSentSelector ] ].

	^self for: sentImplementors asSet! !

!MultiImplementorsActualMessageSendsCollector class methodsFor: 'instance creation' stamp: 'HAW 2/Jan/2020, 5:57:21 pm (UTC)'!
on: sentSelector forAll: types whenSomeAreNotImplemented: notImplementedBlock whenNoImplementors: noImplementorsBlock

	| notImplemented sentImplementors |

	notImplemented := Set new.
	sentImplementors := types
		inject: Set new
		into: [ :sentCompiledMethods :type |
			(type lookupSelector: sentSelector)
				ifNil: [
					notImplemented add: type name.
					sentCompiledMethods add: (NotImplementedMethod class: type selector: sentSelector) ]
				ifNotNil: [ :implementor | sentCompiledMethods add: implementor ].
			sentCompiledMethods ].

	notImplemented notEmpty ifTrue: [ notImplementedBlock value: notImplemented ].
	sentImplementors ifEmpty: noImplementorsBlock.

	^self for: sentImplementors ! !

!MultiImplementorsActualMessageSendsCollector class methodsFor: 'descriptions' stamp: 'HAW 22/Dec/2026, 1:10:12 pm (UTC)'!
descriptionOf: aSentSelector notImplementedIn: classNames

	^aSentSelector, ' is not implemented in: ', classNames asCommaStringAnd, '.'! !

!ParseNodeContextAdaptedVisitor methodsFor: 'visiting' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
visitBlockNode: aBlockNode

	| contextApplierOfBlock |

	contextApplierOfBlock := contextApplier.
	self visitIfNotNil: aBlockNode temporariesDeclaration.
	aBlockNode statementsDo: [ :aStatement |
		self visitStatement: aStatement.
		contextApplier := contextApplier contextAfter: aStatement ].
	contextApplier := contextApplierOfBlock! !

!ParseNodeContextAdaptedVisitor methodsFor: 'visiting' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
visitMessageNode: aMessageNode

	self subclassResponsibility! !

!ParseNodeContextAdaptedVisitor methodsFor: 'visiting' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
visitMessageNodeArguments: aMessageNode

	aMessageNode argumentsInEvaluationOrder do: [ :anArgument |
		contextApplier
			shouldUpdateFor: aMessageNode
			visiting: anArgument
			ifUpdated: [ :aNewContextApplier |
				contextApplier := aNewContextApplier.
				anArgument accept: self.
				self restorePreviousContext ]
			ifNotUpdated: [ anArgument accept: self ] ]! !

!ParseNodeContextAdaptedVisitor methodsFor: 'visiting' stamp: 'HAW 30/Dec/2026, 6:18:11 pm (UTC)'!
visitMessageNodeInCascade: aMessageNode

	self visitMessageNodeArguments: aMessageNode! !

!ParseNodeContextAdaptedVisitor methodsFor: 'visiting' stamp: 'HAW 30/Dec/2026, 5:54:19 pm (UTC)'!
visitStatement: aStatement

	aStatement accept: self! !

!ParseNodeContextAdaptedVisitor methodsFor: 'context' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
restorePreviousContext

	contextApplier := contextApplier previous! !

!ContextAppliersMethodVisitor methodsFor: 'visiting' stamp: 'HAW 30/Dec/2026, 6:48:26 pm (UTC)'!
visitBlockNode: aBlockNode

	aBlockNode = contextNode
		ifTrue: [ self rememberLiveTypeInContext ]
		ifFalse: [ super visitBlockNode: aBlockNode ]! !

!ContextAppliersMethodVisitor methodsFor: 'visiting' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
visitMessageNode: aMessageNode

	aMessageNode receiver accept: self.
	self visitMessageNodeArguments: aMessageNode! !

!ContextAppliersMethodVisitor methodsFor: 'visiting' stamp: 'HAW 30/Dec/2026, 6:48:26 pm (UTC)'!
visitStatement: aStatement

	aStatement = contextNode
		ifTrue: [ self rememberLiveTypeInContext ]
		ifFalse: [ super visitStatement: aStatement ]! !

!ContextAppliersMethodVisitor methodsFor: 'initialization' stamp: 'HAW 30/Dec/2026, 6:48:26 pm (UTC)'!
initializeFor: aCompiledMethod with: aMethodNode on: aParseNode within: aContextNode addingIncompleteTypeInfoTo: aCollectionOfReasons

	compiledMethod := aCompiledMethod.
	methodNode := aMethodNode.
	parseNode := aParseNode.
	contextNode := aContextNode.
	incompleteTypeInfoReasons := aCollectionOfReasons.
	contextApplier := GeneralContextApplier new.
	liveType := LiveType for: #()! !

!ContextAppliersMethodVisitor methodsFor: 'evaluating' stamp: 'HAW 30/Dec/2026, 6:48:26 pm (UTC)'!
liveType

	self visitMethodNode: methodNode.

	^liveType! !

!ContextAppliersMethodVisitor methodsFor: 'evaluating - private' stamp: 'HAW 30/Dec/2026, 6:16:08 pm (UTC)'!
liveTypeInContext

	^parseNode
		liveTypeIn: compiledMethod
		addingIncompleteTypeInfoTo: incompleteTypeInfoReasons
		within: contextApplier! !

!ContextAppliersMethodVisitor methodsFor: 'evaluating - private' stamp: 'HAW 30/Dec/2026, 6:48:26 pm (UTC)'!
rememberLiveTypeInContext

	liveType := self liveTypeInContext! !

!ContextAppliersMethodVisitor class methodsFor: 'instance creation' stamp: 'HAW 30/Dec/2026, 5:55:07 pm (UTC)'!
for: aCompiledMethod with: aMethodNode on: aParseNode within: aContextNode addingIncompleteTypeInfoTo: aCollectionOfReasons

	^self new
		initializeFor: aCompiledMethod
		with: aMethodNode
		on: aParseNode
		within: aContextNode
		addingIncompleteTypeInfoTo: aCollectionOfReasons! !

!TypeCheckerDragonMethodVisitor methodsFor: 'initialization' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
initializeFor: aCompiledMethod collectingIssuesInto: aCollectionOfIssues

	compiledMethod := aCompiledMethod.
	methodNode := aCompiledMethod methodNode.
	issues := aCollectionOfIssues.
	contextApplier := GeneralContextApplier new! !

!TypeCheckerDragonMethodVisitor methodsFor: 'evaluating' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
value

	self visitMethodNode: methodNode! !

!TypeCheckerDragonMethodVisitor methodsFor: 'visiting' stamp: 'HAW 30/Dec/2026, 7:38:16 pm (UTC)'!
visitMessageNode: aMessageNode

	aMessageNode receiver accept: self.
	self typeCheck: aMessageNode.
	self visitMessageNodeArguments: aMessageNode! !

!TypeCheckerDragonMethodVisitor methodsFor: 'visiting' stamp: 'HAW 30/Dec/2026, 8:40:53 pm (UTC)'!
visitMessageNodeInCascade: aMessageNode

	self typeCheck: aMessageNode.
	super visitMessageNodeInCascade: aMessageNode! !

!TypeCheckerDragonMethodVisitor methodsFor: 'type checking' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
checkMessageSentIn: aMessageNode isImplementedIn: aReceiverLiveType

	| implementorsFinder |

	implementorsFinder := Smalltalk
		allActualLocalImplementorsOf: aMessageNode selectorSymbol
		sentTo: aReceiverLiveType.

	implementorsFinder notImplementedIsEmpty ifFalse: [
		issues add: (TypeCheckingDragonError
			forNotImplemented: implementorsFinder notImplemented
			on: compiledMethod
			by: aMessageNode
			of: methodNode) ]! !

!TypeCheckerDragonMethodVisitor methodsFor: 'type checking' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
typeCheck: aMessageNode

	| incompleteTypeInfoReasons receiverLiveType |

	incompleteTypeInfoReasons := OrderedCollection new.
	receiverLiveType := aMessageNode receiverOrCascadeReceiver
		liveTypeIn: compiledMethod
		addingIncompleteTypeInfoTo: incompleteTypeInfoReasons
		within: contextApplier.

	incompleteTypeInfoReasons do: [ :aReason | aReason addTo: self node: aMessageNode ].
	(receiverLiveType classes isEmpty and: [ incompleteTypeInfoReasons isEmpty ])
		ifTrue: [
			issues add: (TypeCheckingDragonIncompleteInformation on: compiledMethod by: aMessageNode of: methodNode) ]
		ifFalse: [ self checkMessageSentIn: aMessageNode isImplementedIn: receiverLiveType ]! !

!TypeCheckerDragonMethodVisitor methodsFor: 'issues' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
addProblem: anIncompleteTypeInfo node: aMessageNode

	issues add: (TypeCheckingDragonIncompleteInformation
		canNotDeduceReceiverTypeDueTo: anIncompleteTypeInfo reasonDescription
		on: compiledMethod
		by: aMessageNode
		of: methodNode)! !

!TypeCheckerDragonMethodVisitor methodsFor: 'issues' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
addWarning: anIncompleteTypeInfo node: aMessageNode

	issues add: (TypeCheckingDragonWarning
		canNotDeduceReceiverTypeDueTo: anIncompleteTypeInfo reasonDescription
		on: compiledMethod
		by: aMessageNode
		of: methodNode)! !

!TypeCheckerDragonMethodVisitor class methodsFor: 'instance creation' stamp: 'HAW 30/Dec/2026, 7:38:16 pm (UTC)'!
for: aCompiledMethod collectingIssuesInto: aCollectionOfIssues

	^self new initializeFor: aCompiledMethod collectingIssuesInto: aCollectionOfIssues! !

!ReceiverTypesOfMessageSendsConform methodsFor: 'initialization' stamp: 'HAW 14/Mar/2019, 1:06:46 pm (UTC)'!
initializeFrom: aCollectionOfSenders to: aCollectionOfImplementors

	senders := aCollectionOfSenders.
	implementors := aCollectionOfImplementors ! !

!ReceiverTypesOfMessageSendsConform methodsFor: 'conforming definition' stamp: 'HAW 22/Dec/2026, 3:37:47 pm (UTC)'!
add: aMessageNode toNotIncludedReceiverTypesIfCorrespond: aReceiverLiveType

	| notIncludedTypes |

	notIncludedTypes := self receiverTypesThatShouldRenameButAreNotIncludedInImplementorTypes: aReceiverLiveType.
	notIncludedTypes ifNotEmpty: [ notIncludedReceiverTypesInMessageSends add: (Array with: currentSender with: aMessageNode with: notIncludedTypes) ]
! !

!ReceiverTypesOfMessageSendsConform methodsFor: 'conforming definition' stamp: 'HAW 22/Dec/2026, 3:37:47 pm (UTC)'!
isMessageSendToAnyImplementor: aReceiverLiveType

	^types anySatisfy: [ :anImplementorType | aReceiverLiveType canBeKindOf: anImplementorType ]! !

!ReceiverTypesOfMessageSendsConform methodsFor: 'conforming definition' stamp: 'HAW 22/Dec/2026, 3:37:47 pm (UTC)'!
receiverTypesThatShouldRenameButAreNotIncludedInImplementorTypes: aReceiverLiveType

	^ aReceiverLiveType classes select: [ :aReceiverType |
		(types noneSatisfy: [ :anImplementorType | aReceiverType includesBehavior: anImplementorType ]) and: [ aReceiverType canUnderstand: sentSelector] ].
! !

!ReceiverTypesOfMessageSendsConform methodsFor: 'evaluation' stamp: 'HAW 27/Jul/2023, 6:25:24 pm (UTC)'!
value

	notIncludedReceiverTypesInMessageSends := OrderedCollection new.

	implementors ifNotEmpty: [
		sentSelector := implementors anyOne selector.
		types := implementors collect: [ :anImplementor | anImplementor methodClass ].

		senders do: [ :aSender |
			currentSender := aSender.
			currentSenderMethodClass := aSender methodClass.
			currentSender notOptimizedMethodNode accept: self ]].

	^notIncludedReceiverTypesInMessageSends! !

!ReceiverTypesOfMessageSendsConform methodsFor: 'visiting' stamp: 'HAW 22/Dec/2026, 3:37:47 pm (UTC)'!
visitMessageNode: aMessageNode

	| receiverLiveType |

	(aMessageNode selector isNamed: sentSelector) ifTrue: [
		"I don't care if the receiver has no types or if there are error collecting the types.
		This should change if we want a more restrictive rename - Hernan"
		receiverLiveType := aMessageNode receiverOrCascadeReceiver liveTypeIn: currentSender addingIncompleteTypeInfoTo: OrderedCollection new.
		(self isMessageSendToAnyImplementor: receiverLiveType) ifTrue: [ self add: aMessageNode toNotIncludedReceiverTypesIfCorrespond: receiverLiveType ]].! !

!ReceiverTypesOfMessageSendsConform methodsFor: 'visiting' stamp: 'HAW 10/Aug/2019, 9:02:16 pm (UTC)'!
visitMessageNodeInCascade: aMessageNode

	self visitMessageNode: aMessageNode ! !

!ReceiverTypesOfMessageSendsConform class methodsFor: 'instance creation' stamp: 'HAW 14/Mar/2019, 1:06:10 pm (UTC)'!
from: aCollectionOfSenders to: aCollectionOfImplementors

	^self new initializeFrom: aCollectionOfSenders to: aCollectionOfImplementors! !

!MethodTypeCheckerVisitor methodsFor: 'evaluating' stamp: 'HAW 21/Aug/2019, 9:29:22 pm (UTC)'!
value

	self
		prepareToValue;
		visitMethodNode: methodNode.
! !

!MethodTypeCheckerVisitor methodsFor: 'casting applier builder' stamp: 'HAW 21/Aug/2019, 5:24:57 pm (UTC)'!
builderForClassEqualOrIdenticalTo: aMessageNode

	^EqualsTypeCastApplierBuilder
		to: aMessageNode receiver receiver key value
		on: aMessageNode receiver arguments first receiver
		during: aMessageNode arguments first
		rejectingDuring: aMessageNode arguments second! !

!MethodTypeCheckerVisitor methodsFor: 'casting applier builder' stamp: 'HAW 21/Aug/2019, 5:24:57 pm (UTC)'!
builderForClassNotEqualOrNotIdenticalTo: aMessageNode

	^EqualsTypeCastApplierBuilder
		to: aMessageNode receiver receiver key value
		on: aMessageNode receiver arguments first receiver
		during: aMessageNode arguments second
		rejectingDuring: aMessageNode arguments first
		! !

!MethodTypeCheckerVisitor methodsFor: 'casting applier builder' stamp: 'HAW 21/Aug/2019, 5:24:57 pm (UTC)'!
builderForEqualOrIdenticalToClass: aMessageNode

	^EqualsTypeCastApplierBuilder
		to: aMessageNode receiver arguments first key value
		on: aMessageNode receiver receiver receiver
		during: aMessageNode arguments first
		rejectingDuring: aMessageNode arguments second! !

!MethodTypeCheckerVisitor methodsFor: 'casting applier builder' stamp: 'HAW 21/Aug/2019, 5:24:57 pm (UTC)'!
builderForEqualOrIdenticalToNil: aMessageNode

	| receiver |

	receiver := aMessageNode receiver receiver.
	receiver isAssignmentNode ifTrue: [ receiver := receiver variable ].

	^ EqualsTypeCastApplierBuilder
		toUndefinedObjectOn: receiver
		during: aMessageNode arguments first
		rejectingDuring: aMessageNode arguments second

		! !

!MethodTypeCheckerVisitor methodsFor: 'casting applier builder' stamp: 'HAW 21/Aug/2019, 5:24:57 pm (UTC)'!
builderForIfNil: aMessageNode

	^EqualsTypeCastApplierBuilder
		toUndefinedObjectOn: aMessageNode receiver
		during: aMessageNode arguments first.


	! !

!MethodTypeCheckerVisitor methodsFor: 'casting applier builder' stamp: 'HAW 21/Aug/2019, 5:24:57 pm (UTC)'!
builderForIfNotNil: aMessageNode

	| receiver |

	receiver := aMessageNode receiverOrCascadeReceiver.
	receiver isAssignmentNode ifTrue: [ receiver := receiver variable ].

	^EqualsTypeCastApplierBuilder
		toUndefinedObjectOn: receiver
		rejectingDuring: aMessageNode arguments first
		! !

!MethodTypeCheckerVisitor methodsFor: 'casting applier builder' stamp: 'HAW 23/Aug/2019, 6:20:31 pm (UTC)'!
builderForIfWithMessageNodeAsCondition: aMessageNode

	| condition |

	condition := aMessageNode receiverOrCascadeReceiver.
	condition isIsNil ifTrue: [^self builderForIsNilCheck: aMessageNode ].
	condition isNotNil ifTrue: [^self builderForNotNilCheck: aMessageNode ].

	condition isEqualOrIdenticalToNil ifTrue: [ ^self builderForEqualOrIdenticalToNil: aMessageNode ].
	condition isNilEqualOrIdenticalTo ifTrue: [ ^self builderForNilEqualOrIdenticalTo: aMessageNode ].
	condition isObjectClassEqualOrIdenticalToClass ifTrue: [ ^self builderForEqualOrIdenticalToClass: aMessageNode ].
	condition isClassEqualOrIdenticalToObjectClass ifTrue: [ ^self builderForClassEqualOrIdenticalTo: aMessageNode ].
	condition isIsKindOfWithLiteralBehavior ifTrue: [ ^self builderForIsKindOf: aMessageNode ].

	condition isNotEqualOrNotIdenticalToNil ifTrue: [ ^self builderForNotEqualOrNotIdenticalToNil: aMessageNode ].
	condition isNilNotEqualOrNotIdenticalTo ifTrue: [ ^self builderForNilNotEqualOrNotIdenticalTo: aMessageNode ].
	condition isObjectClassNotEqualOrNotIdenticalToClass ifTrue: [ ^self builderForNotEqualOrNotIdenticalToClass: aMessageNode ].
	condition isClassNotEqualOrNotIdenticalToObjectClass ifTrue: [ ^self builderForClassNotEqualOrNotIdenticalTo: aMessageNode ].

	^self newBuilderIfIsTypeCheck: condition in: aMessageNode ! !

!MethodTypeCheckerVisitor methodsFor: 'casting applier builder' stamp: 'HAW 21/Aug/2019, 5:25:34 pm (UTC)'!
builderForIsKindOf: aMessageNode

	^IsKindOfTypeCastApplierBuilder
		to: aMessageNode receiver arguments first key value
		on: aMessageNode receiver receiver
		during: aMessageNode arguments first
		rejectingDuring: aMessageNode arguments second! !

!MethodTypeCheckerVisitor methodsFor: 'casting applier builder' stamp: 'HAW 21/Aug/2019, 5:24:57 pm (UTC)'!
builderForIsNilCheck: aMessageNode

	^EqualsTypeCastApplierBuilder
		toUndefinedObjectOn: aMessageNode receiver receiver
		during: aMessageNode arguments first
		rejectingDuring: aMessageNode arguments second
! !

!MethodTypeCheckerVisitor methodsFor: 'casting applier builder' stamp: 'HAW 21/Aug/2019, 5:24:57 pm (UTC)'!
builderForNilEqualOrIdenticalTo: aMessageNode

	^EqualsTypeCastApplierBuilder
		toUndefinedObjectOn: aMessageNode receiver arguments first
		during: aMessageNode arguments first
		rejectingDuring: aMessageNode arguments second
		! !

!MethodTypeCheckerVisitor methodsFor: 'casting applier builder' stamp: 'HAW 21/Aug/2019, 5:24:57 pm (UTC)'!
builderForNilNotEqualOrNotIdenticalTo: aMessageNode

	^EqualsTypeCastApplierBuilder
		toUndefinedObjectOn: aMessageNode receiver arguments first
		during: aMessageNode arguments second
		rejectingDuring: aMessageNode arguments first

		! !

!MethodTypeCheckerVisitor methodsFor: 'casting applier builder' stamp: 'HAW 21/Aug/2019, 5:24:57 pm (UTC)'!
builderForNotEqualOrNotIdenticalToClass: aMessageNode

	^EqualsTypeCastApplierBuilder
		to: aMessageNode receiver arguments first key value
		on: aMessageNode receiver receiver receiver
		during: aMessageNode arguments second
		rejectingDuring: aMessageNode arguments first! !

!MethodTypeCheckerVisitor methodsFor: 'casting applier builder' stamp: 'HAW 21/Aug/2019, 5:24:57 pm (UTC)'!
builderForNotEqualOrNotIdenticalToNil: aMessageNode

	^EqualsTypeCastApplierBuilder
		toUndefinedObjectOn: aMessageNode receiver receiver
		during: aMessageNode arguments second
		rejectingDuring: aMessageNode arguments first
		! !

!MethodTypeCheckerVisitor methodsFor: 'casting applier builder' stamp: 'HAW 21/Aug/2019, 5:24:57 pm (UTC)'!
builderForNotNilCheck: aMessageNode

	^EqualsTypeCastApplierBuilder
		toUndefinedObjectOn: aMessageNode receiver receiver
		during: aMessageNode arguments second
		rejectingDuring: aMessageNode arguments first
! !

!MethodTypeCheckerVisitor methodsFor: 'casting applier builder' stamp: 'HAW 23/Aug/2019, 6:20:05 pm (UTC)'!
newBuilderFor: aMessageNode

	|  condition |

	aMessageNode isIfNil ifTrue: [ ^self builderForIfNil: aMessageNode ].
	aMessageNode isIfNotNil ifTrue: [ ^self builderForIfNotNil: aMessageNode ].
	aMessageNode isIfWithMessageNodeAsCondition ifTrue: [ ^self builderForIfWithMessageNodeAsCondition: aMessageNode ].
	aMessageNode isAnd ifTrue: [
		condition := aMessageNode receiver.
		condition isNotNil ifTrue: [^self builderForNotNilCheck: aMessageNode ]].
	aMessageNode isOr ifTrue: [
		condition := aMessageNode receiver.
		condition isMessageNode ifTrue: [ condition isIsNil ifTrue: [^self builderForIsNilCheck: aMessageNode ]]].

	^NoTypeCastApplierBuilder new
! !

!MethodTypeCheckerVisitor methodsFor: 'casting applier builder' stamp: 'HAW 22/Aug/2019, 9:51:50 pm (UTC)'!
newBuilderIfIsTypeCheck: condition in: aMessageNode

	| incompleteTypeInfoReasons types implementors typesToCastTo typesToReject |

	condition isUnaryMessageSend ifFalse: [ ^NoTypeCastApplierBuilder new ].

	incompleteTypeInfoReasons := OrderedCollection new.
	types := blockCastingApplier receiverTypesFor: condition in: actualMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons.
	incompleteTypeInfoReasons notEmpty ifTrue: [ ^NoTypeCastApplierBuilder new ].

	"I have to converted to array because nil can not be added to sets - Hernan"
	implementors := types asArray collect: [ :aType | aType lookupSelector: condition selectorSymbol ].
	(implementors includes: nil) ifTrue: [ ^NoTypeCastApplierBuilder new ].
	implementors := implementors asIdentitySet.

	typesToCastTo := (implementors reject: [ :anImplementor | anImplementor isReturnSpecialFalse ]) collect: [ :anImplementor | anImplementor methodClass ].
	typesToReject := (implementors reject: [ :anImplementor | anImplementor isReturnSpecialTrue ]) collect: [ :anImplementor | anImplementor methodClass ].

	^IsKindOfManyTypeCastApplierBuilder
		to: typesToCastTo
		rejecting: typesToReject
		on: condition receiver
		during: aMessageNode arguments first
		rejectingDuring: (aMessageNode arguments at: 2 ifAbsent: [ BlockNode empty ]).
	! !

!MethodTypeCheckerVisitor methodsFor: 'initialization' stamp: 'HAW 20/Aug/2019, 1:48:33 am (UTC)'!
initializeFor: aMethodReference collectingErrorsInto: aCollectionOfErrors warningsInto: aCollectionOfWarnings andProblemsInto: aCollectionOfProblems

	methodReference := aMethodReference.
	errors := aCollectionOfErrors.
	warnings := aCollectionOfWarnings.
	problems := aCollectionOfProblems
	! !

!MethodTypeCheckerVisitor methodsFor: 'initialization' stamp: 'HAW 27/Jul/2023, 6:47:30 pm (UTC)'!
prepareToValue

	"I'm using methodNode instead of notOptimizedMethodNode because notOptimizeMethoNode was
	developed after the type cheker and all the type cheker assumes the method is optimized.
	Change methodNode for notOptimizedMethodNode and run the tests to see the impact - Hernan"
	methodNode := methodReference methodNode.
	actualMethod := methodReference compiledMethod.

	blockCastingApplier := NoTypeCastApplier new.
	castingApplierBuilder := NoTypeCastApplierBuilder new.! !

!MethodTypeCheckerVisitor methodsFor: 'visiting' stamp: 'HAW 21/Aug/2019, 3:38:13 pm (UTC)'!
checkMessageSentIn: aMessageNode isImplementedInAll: receiverTypes

	| implementorsFinder |

	implementorsFinder := AllActualLocalImplementors of: aMessageNode selectorSymbol forAll: receiverTypes.
	implementorsFinder value.

	implementorsFinder notImplementedIsEmpty ifFalse: [
		errors add: (TypeCheckingError on: methodReference node: aMessageNode of: methodNode notImplemented: implementorsFinder notImplemented)].
! !

!MethodTypeCheckerVisitor methodsFor: 'visiting' stamp: 'HAW 19/Aug/2019, 4:50:03 pm (UTC)'!
typeCheck: aMessageNode

	self
		withReceiverTypesOf: aMessageNode
		do: [ :receiverTypes | self checkMessageSentIn: aMessageNode isImplementedInAll: receiverTypes ]
	! !

!MethodTypeCheckerVisitor methodsFor: 'visiting' stamp: 'HAW 21/Aug/2019, 5:18:40 pm (UTC)'!
visitArgumentsOf: aMessageNode

	| currentCastingStrategyBuilder |

	currentCastingStrategyBuilder := castingApplierBuilder.
	castingApplierBuilder := self newBuilderFor: aMessageNode.

	aMessageNode argumentsInEvaluationOrder do: [:argument| argument accept: self].

	castingApplierBuilder addAfterMessageTypeCastsTo: blockCastingApplier.
	castingApplierBuilder := currentCastingStrategyBuilder
! !

!MethodTypeCheckerVisitor methodsFor: 'visiting' stamp: 'HAW 21/Aug/2019, 5:18:40 pm (UTC)'!
visitBlockNode: aBlockNode

	blockCastingApplier := castingApplierBuilder for: aBlockNode previous: blockCastingApplier.
	super visitBlockNode: aBlockNode.
	blockCastingApplier := blockCastingApplier previous.

! !

!MethodTypeCheckerVisitor methodsFor: 'visiting' stamp: 'HAW 19/Aug/2019, 4:50:03 pm (UTC)'!
visitMessageNode: aMessageNode

	aMessageNode receiver accept: self.
	aMessageNode selector accept: self.

	self
		typeCheck: aMessageNode;
		visitArgumentsOf: aMessageNode.

! !

!MethodTypeCheckerVisitor methodsFor: 'visiting' stamp: 'HAW 19/Aug/2019, 4:50:03 pm (UTC)'!
visitMessageNodeInCascade: aMessageNode

	aMessageNode selector accept: self.

	self
		typeCheck: aMessageNode;
		visitArgumentsOf: aMessageNode.

	! !

!MethodTypeCheckerVisitor methodsFor: 'visiting' stamp: 'HAW 22/Aug/2019, 1:23:41 am (UTC)'!
withReceiverTypesOf: aMessageNode do: aTypesBlock

	| incompleteTypeInfoReasons receiverTypes |

	incompleteTypeInfoReasons := OrderedCollection new.
	receiverTypes := blockCastingApplier receiverTypesFor: aMessageNode in: actualMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons.
	incompleteTypeInfoReasons do: [ :anIncompleteTypeInfoReason | anIncompleteTypeInfoReason addTo: self node: aMessageNode ].

	(receiverTypes isEmpty and: [ incompleteTypeInfoReasons isEmpty ])
		ifTrue: [ problems add: (TypeCheckingProblem forReceiverWithNoTypesOn: methodReference node: aMessageNode of: methodNode)]
		ifFalse: [ aTypesBlock value: receiverTypes ]
		! !

!MethodTypeCheckerVisitor methodsFor: 'problems' stamp: 'HAW 20/Aug/2019, 1:47:23 am (UTC)'!
addProblem: anIncompleteTypeInfoWarning node: aMessageNode

	problems add: (TypeCheckingProblem
			canNotDeduceReceiverTypeDueTo: anIncompleteTypeInfoWarning reasonDescription on: methodReference node: aMessageNode of: methodNode)! !

!MethodTypeCheckerVisitor methodsFor: 'warnings' stamp: 'HAW 20/Aug/2019, 1:47:23 am (UTC)'!
addWarning: anIncompleteTypeInfoError node: aMessageNode

	warnings add: (TypeCheckingWarning
			canNotDeduceReceiverTypeDueTo: anIncompleteTypeInfoError reasonDescription on: methodReference node: aMessageNode of: methodNode)! !

!MethodTypeCheckerVisitor class methodsFor: 'instace creation' stamp: 'HAW 20/Aug/2019, 1:48:43 am (UTC)'!
for: aMethodReference collectingErrorsInto: anCollectionOfErrors warningsInto: aCollectionOfWarnings andProblemsInto: aCollectionOfProblems

	^self new initializeFor: aMethodReference collectingErrorsInto: anCollectionOfErrors warningsInto: aCollectionOfWarnings andProblemsInto: aCollectionOfProblems
	! !

!MethodNotAnnotatingTypes methodsFor: 'private' stamp: 'HAW 27/Mar/2019, 1:51:58 pm (UTC)'!
isResumable

	^ true! !

!MethodNotAnnotatingTypes methodsFor: 'initialization' stamp: 'HAW 27/Mar/2019, 1:55:53 pm (UTC)'!
initializeFor: aMethod

	method := aMethod! !

!MethodNotAnnotatingTypes methodsFor: 'exceptionDescription' stamp: 'HAW 27/Mar/2019, 1:56:33 pm (UTC)'!
messageText

	messageText ifNil: [ messageText := method classAndSelector, ' is not anottating types' ].
	^messageText! !

!MethodNotAnnotatingTypes methodsFor: 'method' stamp: 'HAW 27/Mar/2019, 1:59:59 pm (UTC)'!
method

	^method! !

!MethodNotAnnotatingTypes class methodsFor: 'signaling' stamp: 'HAW 27/Mar/2019, 1:55:36 pm (UTC)'!
signalFor: aMethod

	^(self for: aMethod) signal! !

!MethodNotAnnotatingTypes class methodsFor: 'instance creation' stamp: 'HAW 27/Mar/2019, 1:55:18 pm (UTC)'!
for: aMethod

	^self new initializeFor: aMethod! !

!CanNotChangeSelectorWithNotIncludedTypes methodsFor: 'labels' stamp: 'HAW 14/Mar/2019, 9:49:19 pm (UTC)'!
messageSendWithInvalidReceiverTypesLabelFor: array

	^String streamContents: [ :stream |
		array first printClassAndSelectorOn: stream.
		stream
			nextPutAll: ' - Message send: ';
			print: array second;
			nextPutAll: ' - Missing Types: ';
			nextPutAll: array third asCommaSeparated: [ :type | stream nextPutAll: type name ]]	! !

!CanNotChangeSelectorWithNotIncludedTypes methodsFor: 'labels' stamp: 'HAW 14/Mar/2019, 2:10:11 pm (UTC)'!
messageSendsWithInvalidReceiverTypes

	^messageSendsWithInvalidReceiverTypes! !

!CanNotChangeSelectorWithNotIncludedTypes methodsFor: 'labels' stamp: 'HAW 14/Mar/2019, 9:48:05 pm (UTC)'!
messageSendsWithInvalidReceiverTypesAsLabels

	^messageSendsWithInvalidReceiverTypes collect: [ :array | self messageSendWithInvalidReceiverTypesLabelFor: array ].
		! !

!CanNotChangeSelectorWithNotIncludedTypes methodsFor: 'initialization' stamp: 'HAW 14/Mar/2019, 2:09:13 pm (UTC)'!
initializeWith: aMessageSendsWithInvalidReceiverTypes

	messageSendsWithInvalidReceiverTypes := aMessageSendsWithInvalidReceiverTypes ! !

!CanNotChangeSelectorWithNotIncludedTypes methodsFor: 'exceptionDescription' stamp: 'HAW 14/Mar/2019, 9:30:24 pm (UTC)'!
messageText

	^'There are receiver types of message sends not included in implementor types'
	"^String streamContents: [ :stream |
		stream nextPutAll: 'There are receiver types of message sends not included in implementor types'; newLine.
		messageSendsWithInvalidReceiverTypes
			do: [ :array |
				array first printClassAndSelectorOn: stream.
				stream
					nextPutAll: ' - Message send: ';
					print: array second;
					nextPutAll: ' - Types: ';
					nextPutAll: array third asCommaSeparated: [ :type | stream nextPutAll: type name ];
					newLine]
			separatedBy: [ stream newLine ]]
		" ! !

!CanNotChangeSelectorWithNotIncludedTypes class methodsFor: 'signaling' stamp: 'HAW 14/Mar/2019, 2:08:34 pm (UTC)'!
signalWith: messageSendsWithInvalidReceiverTypes

	(self with: messageSendsWithInvalidReceiverTypes) signal! !

!CanNotChangeSelectorWithNotIncludedTypes class methodsFor: 'instance creation' stamp: 'HAW 14/Mar/2019, 2:08:56 pm (UTC)'!
with: messageSendsWithInvalidReceiverTypes

	^self new initializeWith: messageSendsWithInvalidReceiverTypes! !

!ActualSendersMessageSet methodsFor: 'message sends ranges' stamp: 'HAW 22/Dec/2026, 1:14:20 pm (UTC)'!
messageSendsRangesOf: aSelector

	^ selectedMessage
		ifNil: [ #() ]
		ifNotNil: [selectedMessage rangesOfSendsOfAll: sentImplementors ]
! !

!ActualSendersMessageSet methodsFor: 'initialization' stamp: 'HAW 22/Dec/2026, 1:14:20 pm (UTC)'!
initializeSentImplementors: aSentImplementors

	sentImplementors := aSentImplementors! !

!ActualSendersMessageSet class methodsFor: 'instance creation' stamp: 'HAW 22/Dec/2026, 1:14:20 pm (UTC)'!
messageList: messageList sentImplementors: sentImplementors

	| newInstance |

	newInstance := self messageList: messageList.
	^newInstance initializeSentImplementors: sentImplementors! !

!TypeCheckingResultSet methodsFor: 'list' stamp: 'HAW 9/Aug/2019, 1:36:26 pm (UTC)'!
calculateList

	messageList := methodTypeChecker errorsAndWarningsAsMethodReferencesWithProblems: showProblems.
	self reformulateList.
	! !

!TypeCheckingResultSet methodsFor: 'accessing' stamp: 'HAW 18/Jul/2019, 10:27:36 pm (UTC)'!
contents: aString notifying: aRequestor

	| result |

	result := super contents: aString notifying: aRequestor.
	methodTypeChecker := methodTypeChecker value.
	self calculateList.

	^result
! !

!TypeCheckingResultSet methodsFor: 'source code ranges' stamp: 'HAW 18/Jul/2019, 3:13:44 am (UTC)'!
messageSendsRangesOf: aSelector

	^ selectedMessage
		ifNil: [ #() ]
		ifNotNil: [ selectedMessage sourceCodeRange ]
! !

!TypeCheckingResultSet methodsFor: 'initialization' stamp: 'HAW 27/Apr/2023, 9:14:48 pm (UTC)'!
initializeFor: aMethodTypeChecker showingProblems: showingProblems

	methodTypeChecker := aMethodTypeChecker.
	showProblems := showingProblems.
	self calculateList.

	"It does not matter the methodSelector, it is just a symbol that flags that ranges should be look for selecting - Hernan"
	self autoHighlightString: methodTypeChecker methodSelector allOccurrences: false! !

!TypeCheckingResultSet class methodsFor: 'instance creation' stamp: 'HAW 9/Aug/2019, 1:29:20 pm (UTC)'!
for: aMethodTypeChecker showingProblems: showingProblems

	^self new initializeFor: aMethodTypeChecker showingProblems: showingProblems
! !

!ActualImplementorsFinder methodsFor: 'implementors' stamp: 'HAW 4/Apr/2019, 1:07:09 pm (UTC)'!
implementorsIsEmpty

	^implementors isEmpty ! !

!ActualImplementorsFinder methodsFor: 'implementors' stamp: 'HAW 4/Apr/2019, 1:07:13 pm (UTC)'!
implementorsSize

	^implementors size! !

!ActualImplementorsFinder methodsFor: 'implementors' stamp: 'HAW 4/Apr/2019, 1:07:18 pm (UTC)'!
implementorsSorted

	^implementors asArray sort! !

!ActualImplementorsFinder methodsFor: 'implementors' stamp: 'HAW 4/Apr/2019, 1:07:41 pm (UTC)'!
totalSize

	^self implementorsSize + self notImplementedSize! !

!ActualImplementorsFinder methodsFor: 'initialization' stamp: 'HAW 21/Dec/2026, 11:29:00 pm (UTC)'!
initializeOf: aSelector sentTo: aLiveType

	selector := aSelector.
	liveType := aLiveType! !

!ActualImplementorsFinder methodsFor: 'not implemented' stamp: 'HAW 17/Jul/2019, 10:12:29 pm (UTC)'!
notImplemented

	^notImplemented! !

!ActualImplementorsFinder methodsFor: 'not implemented' stamp: 'HAW 4/Apr/2019, 1:07:26 pm (UTC)'!
notImplementedIsEmpty

	^notImplemented isEmpty ! !

!ActualImplementorsFinder methodsFor: 'not implemented' stamp: 'HAW 4/Apr/2019, 1:07:31 pm (UTC)'!
notImplementedSize

	^notImplemented size! !

!ActualImplementorsFinder methodsFor: 'not implemented' stamp: 'HAW 4/Apr/2019, 1:07:36 pm (UTC)'!
notImplementedSorted

	^notImplemented sort ! !

!ActualImplementorsFinder methodsFor: 'types' stamp: 'HAW 21/Dec/2026, 11:29:00 pm (UTC)'!
types

	^liveType classes! !

!ActualImplementorsFinder methodsFor: 'selector' stamp: 'HAW 4/Apr/2019, 1:08:10 pm (UTC)'!
selector

	^selector ! !

!ActualImplementorsFinder methodsFor: 'evaluating' stamp: 'HAW 4/Apr/2019, 1:09:39 pm (UTC)'!
value

	self subclassResponsibility ! !

!ActualImplementorsFinder methodsFor: 'printing' stamp: 'HAW 4/Apr/2019, 1:09:20 pm (UTC)'!
finderTypeString

	self subclassResponsibility ! !

!ActualImplementorsFinder methodsFor: 'printing' stamp: 'HAW 21/Dec/2026, 11:29:42 pm (UTC)'!
label

	^self finderTypeString, ' Implementors of ', selector, ' in ', (liveType printStringListingUpTo: 5)! !

!ActualImplementorsFinder class methodsFor: 'instance creation' stamp: 'HAW 21/Dec/2026, 11:29:00 pm (UTC)'!
of: aSelector forAll: classes

	^self of: aSelector sentTo: (LiveType for: classes)! !

!ActualImplementorsFinder class methodsFor: 'instance creation' stamp: 'HAW 21/Dec/2026, 11:29:00 pm (UTC)'!
of: aSelector sentTo: aLiveType

	^self new initializeOf: aSelector sentTo: aLiveType! !

!AllActualImplementors methodsFor: 'evaluating' stamp: 'HAW 21/Dec/2026, 11:29:00 pm (UTC)'!
value

	| typeImplementors |

	notImplemented := OrderedCollection new.
	implementors := Set new.
	(liveType classesToFindImplementorsOf: selector) do: [ :aType |
		typeImplementors := Smalltalk actualImplementorsOf: selector in: aType.
		typeImplementors isEmpty
			ifTrue: [ notImplemented add: (NotImplementedMethod class: aType selector: selector) ]
			ifFalse: [ implementors addAll: typeImplementors ]].

	^self! !

!AllActualImplementors methodsFor: 'printing' stamp: 'HAW 4/Apr/2019, 1:09:47 pm (UTC)'!
finderTypeString

	^'Actual'! !

!AllActualLocalImplementors methodsFor: 'evaluating' stamp: 'HAW 21/Dec/2026, 11:29:00 pm (UTC)'!
value

	notImplemented := OrderedCollection new.
	implementors := liveType classes
		inject: IdentitySet new
		into: [ :methods :aClass |
			(aClass lookupSelector: selector )
				ifNil: [ notImplemented add: (NotImplementedMethod class: aClass selector: selector ) ]
				ifNotNil: [ :method | methods add: method ].
			methods ].

	implementors := implementors collect: [ :method | method asMethodReference ].

	^self
! !

!AllActualLocalImplementors methodsFor: 'printng' stamp: 'HAW 4/Apr/2019, 1:04:41 pm (UTC)'!
finderTypeString

	^'Actual Local'! !

!BrowseActualSelectors methodsFor: 'initialization' stamp: 'HAW 30/Nov/2018, 9:18:53 pm (UTC)'!
initializeOf: aMethodNode definedIn: aClass withCursorAt: aPosition in: aMorph

	methodNode := aMethodNode.
	class := aClass.
	cursorPosition := aPosition.
	morph := aMorph ! !

!BrowseActualSelectors methodsFor: 'browsing' stamp: 'HAW 21/Dec/2026, 11:34:41 pm (UTC)'!
browse

	self lookUpSentMessageIfNone: [ ^morph flash ].

	receiverLiveType classes
		ifEmpty: [ self browseActualWithNoTypeInfo ]
		ifNotEmpty: [ self browseActualWithTypeInfo ]! !

!BrowseActualSelectors methodsFor: 'browsing-private' stamp: 'HAW 21/Dec/2026, 11:34:41 pm (UTC)'!
browseActualWithNoTypeInfo

	(self confirm: 'There is no type info for ', receiverNode nodeTypeAndIdentifierPrintString, '
Do you want to see all ', self browseActualLabel, '?') ifTrue: [ self browseAll ]! !

!BrowseActualSelectors methodsFor: 'browsing-private' stamp: 'HAW 21/Feb/2019, 2:35:48 am (UTC)'!
browseActualWithTypeInfo

	incompleteTypeInfoReasons isEmpty
		ifTrue: [ self browseActualWithTypeInfoNoMatterIncompleteTypeInfo ]
		ifFalse: [ self browseActualWithTypeInfoAndIncompleteTypeInfo ]

! !

!BrowseActualSelectors methodsFor: 'browsing-private' stamp: 'HAW 21/Feb/2019, 2:37:03 am (UTC)'!
browseActualWithTypeInfoAndIncompleteTypeInfo

	| menu labels icons selectionIndex |

	labels := OrderedCollection with: self showBrowseActualAnywayLabel with: self seeAllLabel.
	icons := OrderedCollection with: Theme current acceptIcon with: Theme current acceptIcon.
	incompleteTypeInfoReasons := incompleteTypeInfoReasons asArray.
	incompleteTypeInfoReasons do: [ :anIncompleteTypeInfo |
		labels add: anIncompleteTypeInfo reasonDescription.
		icons add: Theme current closeIcon ].

	menu := PopUpMenu labelArray: labels lines: #(2) icons: icons.
	selectionIndex := menu startUpWithCaption: self incompleteTypeInfoQuestionTitle.
	selectionIndex = 1 ifTrue: [ ^self browseActualWithTypeInfoNoMatterIncompleteTypeInfo ].
	selectionIndex = 2 ifTrue: [ ^self browseAll ].
	selectionIndex > 2 ifTrue: [ ^(incompleteTypeInfoReasons at: selectionIndex - 2) browse ]
! !

!BrowseActualSelectors methodsFor: 'browsing-private' stamp: 'HAW 21/Dec/2026, 11:34:41 pm (UTC)'!
browseActualWithTypeInfoNoMatterIncompleteTypeInfo

	self subclassResponsibility! !

!BrowseActualSelectors methodsFor: 'browsing-private' stamp: 'HAW 30/Nov/2018, 9:28:10 pm (UTC)'!
browseAll

	self subclassResponsibility ! !

!BrowseActualSelectors methodsFor: 'browsing-labels-private' stamp: 'HAW 21/Feb/2019, 2:36:28 am (UTC)'!
browseActualLabel

	self subclassResponsibility ! !

!BrowseActualSelectors methodsFor: 'browsing-labels-private' stamp: 'HAW 19/Dec/2018, 8:51:35 pm (UTC)'!
incompleteTypeInfoQuestionTitle

	^'Incomplete type info. What do you want to do?'! !

!BrowseActualSelectors methodsFor: 'browsing-labels-private' stamp: 'HAW 21/Feb/2019, 2:36:28 am (UTC)'!
seeAllLabel

	^'See all ', self browseActualLabel! !

!BrowseActualSelectors methodsFor: 'browsing-labels-private' stamp: 'HAW 21/Feb/2019, 2:37:03 am (UTC)'!
showBrowseActualAnywayLabel

	self subclassResponsibility ! !

!BrowseActualSelectors methodsFor: 'sent message' stamp: 'HAW 21/Dec/2026, 11:31:58 pm (UTC)'!
lookUpSentMessageIfNone: aNoneBlock

	self lookUpMethod.
	self isCursorAtMethodSelector ifTrue: [ ^self lookUpMethodAsSentMessage ].

	methodNode
		withParseNodeIncluding: cursorPosition
		do: [ :aNodeUnderCursor | aNodeUnderCursor isMessageNode ifTrue: [ ^self lookUpSentMessageOf: aNodeUnderCursor ] ]
		ifAbsent: [].

	^aNoneBlock value! !

!BrowseActualSelectors methodsFor: 'sent message-private' stamp: 'HAW 21/Dec/2026, 11:31:58 pm (UTC)'!
isCursorAtMethodSelector

	^cursorPosition < methodNode selectorLastPosition! !

!BrowseActualSelectors methodsFor: 'sent message-private' stamp: 'HAW 21/Dec/2026, 11:31:34 pm (UTC)'!
lookUpMethod

	| methodSelector |

	methodSelector := methodNode selector.
	methodToLookUp := class
		compiledMethodAt: methodSelector
		ifAbsent: [ NotImplementedMethod class: class selector: methodSelector ]! !

!BrowseActualSelectors methodsFor: 'sent message-private' stamp: 'HAW 21/Dec/2026, 11:31:58 pm (UTC)'!
lookUpMethodAsSentMessage

	sentSelector := methodNode selector.
	incompleteTypeInfoReasons := Set new.
	receiverLiveType := ClassLiveType of: class! !

!BrowseActualSelectors methodsFor: 'sent message-private' stamp: 'HAW 21/Dec/2026, 11:34:41 pm (UTC)'!
lookUpSentMessageOf: aMessageNode

	sentSelector := aMessageNode selector key.
	receiverNode := aMessageNode receiverOrCascadeReceiver.
	incompleteTypeInfoReasons := Set new.
	receiverLiveType := receiverNode
		liveTypeIn: methodToLookUp
		addingIncompleteTypeInfoTo: incompleteTypeInfoReasons! !

!BrowseActualSelectors class methodsFor: 'instance creation' stamp: 'HAW 30/Nov/2018, 9:41:34 pm (UTC)'!
browseOf: aMethodNode definedIn: aClass withCursorAt: aPosition in: aMorph

	^(self of: aMethodNode definedIn: aClass withCursorAt: aPosition in: aMorph) browse! !

!BrowseActualSelectors class methodsFor: 'instance creation' stamp: 'HAW 30/Nov/2018, 9:18:18 pm (UTC)'!
of: aMethodNode definedIn: aClass withCursorAt: aPosition in: aMorph

	^self new initializeOf: aMethodNode definedIn: aClass withCursorAt: aPosition in: aMorph
! !

!BrowseActualImplementors methodsFor: 'browsing-private' stamp: 'HAW 21/Dec/2026, 11:34:41 pm (UTC)'!
browseActualWithTypeInfoNoMatterIncompleteTypeInfo

	Smalltalk browseActualImplementorsFinder: self finder! !

!BrowseActualImplementors methodsFor: 'browsing-private' stamp: 'HAW 30/Nov/2018, 9:36:09 pm (UTC)'!
browseAll

	Smalltalk browseAllImplementorsOf: sentSelector 	! !

!BrowseActualImplementors methodsFor: 'browsing-labels-private' stamp: 'HAW 21/Feb/2019, 2:36:27 am (UTC)'!
browseActualLabel

	^'implementors'! !

!BrowseActualImplementors methodsFor: 'browsing-labels-private' stamp: 'HAW 21/Feb/2019, 2:37:03 am (UTC)'!
showBrowseActualAnywayLabel

	^'Show actual implementors anyway' ! !

!BrowseActualImplementors methodsFor: 'sent message' stamp: 'HAW 21/Dec/2026, 11:31:34 pm (UTC)'!
finder

	^Smalltalk allActualImplementorsOf: sentSelector sentTo: receiverLiveType! !

!BrowseActualLocalImplementors methodsFor: 'sent message' stamp: 'HAW 21/Dec/2026, 11:34:01 pm (UTC)'!
finder

	^self isCursorAtMethodSelector
		ifTrue: [ super finder ]
		ifFalse: [ Smalltalk allActualLocalImplementorsOf: sentSelector sentTo: receiverLiveType ]! !

!BrowseActualSenders methodsFor: 'browsing-private' stamp: 'HAW 22/Dec/2026, 1:11:21 pm (UTC)'!
browseActualOfChosenReceiverType

	| options menu selectionIndex |

	options := self receiverTypeOptions.
	menu := PopUpMenu labelArray: (options collect: [ :anOption | anOption key ]).
	selectionIndex := menu startUpWithCaption: self receiverTypeQuestion.

	selectionIndex = 0 ifFalse: [ self browseActualSendersOf: (options at: selectionIndex) value ]! !

!BrowseActualSenders methodsFor: 'browsing-private' stamp: 'HAW 22/Dec/2026, 1:11:21 pm (UTC)'!
browseActualSendersOf: aSentImplementor

	| collector |

	collector := MultiImplementorsActualMessageSendsCollector for: { aSentImplementor }.

	Smalltalk openActualSendersCollectedBy: collector value! !

!BrowseActualSenders methodsFor: 'browsing-private' stamp: 'HAW 22/Dec/2026, 1:11:21 pm (UTC)'!
browseActualWithTypeInfoNoMatterIncompleteTypeInfo

	self shouldAskForReceiverType
		ifTrue: [ self browseActualOfChosenReceiverType ]
		ifFalse: [ Smalltalk browseActualSendersCollector: self collector ]! !

!BrowseActualSenders methodsFor: 'browsing-private' stamp: 'HAW 1/Dec/2018, 1:56:12 pm (UTC)'!
browseAll

	Smalltalk browseAllCallsOn: sentSelector ! !

!BrowseActualSenders methodsFor: 'browsing-labels-private' stamp: 'HAW 21/Feb/2019, 2:36:28 am (UTC)'!
browseActualLabel

	^'senders'! !

!BrowseActualSenders methodsFor: 'browsing-labels-private' stamp: 'HAW 21/Feb/2019, 2:37:03 am (UTC)'!
showBrowseActualAnywayLabel

	^'Show actual senders anyway' ! !

!BrowseActualSenders methodsFor: 'sent message' stamp: 'HAW 22/Dec/2026, 12:12:18 am (UTC)'!
collector

	^self isCursorAtMethodSelector
		ifTrue: [ MultiImplementorsActualMessageSendsCollector for: { methodToLookUp } ]
		ifFalse: [ MultiImplementorsActualMessageSendsCollector of: sentSelector sentTo: receiverLiveType ]! !

!BrowseActualSenders methodsFor: 'receiver type' stamp: 'HAW 22/Dec/2026, 1:10:40 pm (UTC)'!
receiverTypeOptions

	| inheritedImplementor |

	inheritedImplementor := class lookupSelector: sentSelector.

	^{
		(class name, ', where it is not implemented yet') -> methodToLookUp.
		(inheritedImplementor methodClass name, ', the superclass that implements it') -> inheritedImplementor }! !

!BrowseActualSenders methodsFor: 'receiver type' stamp: 'HAW 22/Dec/2026, 1:10:12 pm (UTC)'!
receiverTypeQuestion

	| description |

	description := MultiImplementorsActualMessageSendsCollector
		descriptionOf: sentSelector
		notImplementedIn: { class name }.

	^description, '
Browse the senders when the receiver''s type is:'! !

!BrowseActualSenders methodsFor: 'receiver type' stamp: 'HAW 22/Dec/2026, 1:09:34 pm (UTC)'!
shouldAskForReceiverType

	^self isCursorAtMethodSelector and: [
		methodToLookUp isValid not and: [ class canUnderstand: sentSelector ] ]! !

!IncompleteTypeInfo methodsFor: 'initialization' stamp: 'HAW 3/Dec/2018, 2:53:42 pm (UTC)'!
initializeOf: aMethodReference describedAs: aReasonDescription

	methodReference := aMethodReference.
	reasonDescription := aReasonDescription ! !

!IncompleteTypeInfo methodsFor: 'accessing' stamp: 'HAW 1/Dec/2018, 11:10:43 pm (UTC)'!
methodReference

	^methodReference! !

!IncompleteTypeInfo methodsFor: 'accessing' stamp: 'HAW 3/Dec/2018, 2:54:34 pm (UTC)'!
reasonDescription

	^reasonDescription ! !

!IncompleteTypeInfo methodsFor: 'browsing' stamp: 'HAW 1/Dec/2018, 11:14:05 pm (UTC)'!
browse

	BrowserWindow fullOnClass: methodReference actualClass selector: methodReference methodSymbol ! !

!IncompleteTypeInfo methodsFor: 'comparing' stamp: 'HAW 3/Dec/2018, 2:54:13 pm (UTC)'!
= anObject

	^ self class = anObject class and: [ reasonDescription = anObject reasonDescription]! !

!IncompleteTypeInfo methodsFor: 'comparing' stamp: 'HAW 3/Dec/2018, 2:54:19 pm (UTC)'!
hash

	^reasonDescription hash! !

!IncompleteTypeInfo class methodsFor: 'instance creation' stamp: 'HAW 3/Dec/2018, 2:53:20 pm (UTC)'!
of: aMethodReference describedAs: aReasonDescription

	^self new initializeOf: aMethodReference describedAs: aReasonDescription! !

!IncompleteTypeInfoError methodsFor: 'as yet unclassified' stamp: 'HAW 9/Aug/2019, 11:59:12 am (UTC)'!
addTo: aMethodTypeCheckerVisitor node: aMessageNode

	aMethodTypeCheckerVisitor addWarning: self node: aMessageNode ! !

!IncompleteTypeInfoError class methodsFor: 'instance creation' stamp: 'HAW 9/Aug/2019, 11:40:21 am (UTC)'!
dueToMissingImplementationOf: aMethodReference

	^self of: aMethodReference describedAs: (self missingImplementationDescriptionOf: aMethodReference)! !

!IncompleteTypeInfoError class methodsFor: 'error descriptions' stamp: 'HAW 9/Aug/2019, 12:25:56 pm (UTC)'!
missingImplementationDescriptionOf: aMethodReference

	^'#', aMethodReference selector, ' not implemented in ', aMethodReference actualClass name! !

!IncompleteTypeInfoWarning methodsFor: 'as yet unclassified' stamp: 'HAW 9/Aug/2019, 12:00:36 pm (UTC)'!
addTo: aMethodTypeCheckerVisitor node: aMessageNode

	aMethodTypeCheckerVisitor addProblem: self node: aMessageNode ! !

!IncompleteTypeInfoWarning class methodsFor: 'instance creation' stamp: 'HAW 9/Aug/2019, 11:40:32 am (UTC)'!
dueToNoReturnTypeOf: aMethodReference

	^self of: aMethodReference describedAs: (self noReturnTypesDescriptionOf: aMethodReference)! !

!IncompleteTypeInfoWarning class methodsFor: 'error descriptions' stamp: 'HAW 9/Aug/2019, 11:42:16 am (UTC)'!
noReturnTypesDescriptionOf: aMethodReference

	^'There is no return type info for ', aMethodReference classAndSelector! !

!LiveType methodsFor: 'printing' stamp: 'HAW 12/Sep/2026, 10:57:17 pm (UTC)'!
printClassesOn: aStream! !

!LiveType methodsFor: 'printing' stamp: 'HAW 12/Sep/2026, 11:10:05 pm (UTC)'!
printClassesOn: aStream upTo: aNumberOfClasses! !

!LiveType methodsFor: 'printing' stamp: 'HAW 12/Sep/2026, 10:55:01 pm (UTC)'!
printNameOn: aStream

	self subclassResponsibility! !

!LiveType methodsFor: 'printing' stamp: 'HAW 12/Sep/2026, 11:08:48 pm (UTC)'!
printNilableNameOn: aStream

	self printNameOn: aStream.
	aStream nextPutAll: '|nil'! !

!LiveType methodsFor: 'printing' stamp: 'HAW 20/Dec/2026, 10:46:37 pm (UTC)'!
printOn: aStream

	self printOn: aStream printingClassesWith: [ self printClassesOn: aStream ]! !

!LiveType methodsFor: 'printing' stamp: 'HAW 20/Dec/2026, 10:46:37 pm (UTC)'!
printOn: aStream listingUpTo: aNumberOfClasses

	self printOn: aStream printingClassesWith: [ self printClassesOn: aStream upTo: aNumberOfClasses ]! !

!LiveType methodsFor: 'printing' stamp: 'HAW 20/Dec/2026, 10:43:22 pm (UTC)'!
printReducedClassesOn: aStream! !

!LiveType methodsFor: 'printing' stamp: 'HAW 20/Dec/2026, 10:46:37 pm (UTC)'!
printReducedOn: aStream

	self printOn: aStream printingClassesWith: [ self printReducedClassesOn: aStream ]! !

!LiveType methodsFor: 'printing' stamp: 'HAW 17/Dec/2026, 10:21:36 pm (UTC)'!
printStringListingUpTo: aNumberOfClasses

	^String streamContents: [ :aStream | self printOn: aStream listingUpTo: aNumberOfClasses ]! !

!LiveType methodsFor: 'printing' stamp: 'HAW 20/Dec/2026, 10:43:22 pm (UTC)'!
reducedPrintString

	^String streamContents: [ :aStream | self printReducedOn: aStream ]! !

!LiveType methodsFor: 'union' stamp: 'HAW 30/Sep/2026, 4:39:53 pm (UTC)'!
union: aLiveType

	^aLiveType unionPrecededBy: self! !

!LiveType methodsFor: 'union' stamp: 'HAW 30/Sep/2026, 4:39:16 pm (UTC)'!
unitedTypes

	^{ self }! !

!LiveType methodsFor: 'accessing' stamp: 'HAW 13/Sep/2026, 11:51:18 pm (UTC)'!
classes

	self subclassResponsibility! !

!LiveType methodsFor: 'accessing' stamp: 'HAW 13/Sep/2026, 11:54:26 pm (UTC)'!
selectors

	self subclassResponsibility! !

!LiveType methodsFor: 'union - private' stamp: 'HAW 30/Sep/2026, 4:39:53 pm (UTC)'!
unionPrecededBy: aLiveType

	^self class unionOf: aLiveType unitedTypes , self unitedTypes! !

!LiveType methodsFor: 'nil' stamp: 'HAW 30/Sep/2026, 4:33:29 pm (UTC)'!
orNil

	^NilableLiveType of: self! !

!LiveType methodsFor: 'nil' stamp: 'HAW 30/Sep/2026, 4:36:51 pm (UTC)'!
withoutNil

	^self! !

!LiveType methodsFor: 'comparing' stamp: 'HAW 30/Sep/2026, 4:34:29 pm (UTC)'!
= anObject

	^self class = anObject class and: [ self classes asSet = anObject classes asSet ]! !

!LiveType methodsFor: 'comparing' stamp: 'HAW 30/Sep/2026, 4:34:29 pm (UTC)'!
hash

	^self classes inject: self class hash into: [ :combinedHash :aClass | combinedHash bitXor: aClass hash ]! !

!LiveType methodsFor: 'displaying' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
addNilableTo: aTypesDisplay

	self addTo: aTypesDisplay.
	aTypesDisplay addCanBeNil! !

!LiveType methodsFor: 'displaying' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
addTo: aTypesDisplay

	self subclassResponsibility! !

!LiveType methodsFor: 'common superclass' stamp: 'HAW 28/Dec/2026, 6:28:59 pm (UTC)'!
commonSuperclassIfNone: aNoneBlock

	self subclassResponsibility! !

!LiveType methodsFor: 'common superclass' stamp: 'HAW 20/Dec/2026, 4:34:25 pm (UTC)'!
withCommonSuperclassDo: aCommonSuperclassBlock ifNone: aNoneBlock ifUnknown: anUnknownBlock

	self subclassResponsibility! !

!LiveType methodsFor: 'common superclass' stamp: 'HAW 20/Dec/2026, 4:34:25 pm (UTC)'!
withNilableCommonSuperclassDo: aCommonSuperclassBlock ifNone: aNoneBlock ifUnknown: anUnknownBlock

	^self
		withCommonSuperclassDo: aCommonSuperclassBlock
		ifNone: aNoneBlock
		ifUnknown: anUnknownBlock! !

!LiveType methodsFor: 'printing - private' stamp: 'HAW 20/Dec/2026, 10:46:37 pm (UTC)'!
printOn: aStream printingClassesWith: aClassesPrintingBlock

	aStream nextPut: $<.
	self printNameOn: aStream.
	aClassesPrintingBlock value.
	aStream nextPut: $>! !

!LiveType methodsFor: 'implementors' stamp: 'HAW 21/Dec/2026, 7:01:57 pm (UTC)'!
classesToFindImplementorsOf: aSelector

	^self classes! !

!LiveType methodsFor: 'senders' stamp: 'HAW 22/Dec/2026, 12:13:16 am (UTC)'!
classesToFindSendersOf: aSelector

	^self classes! !

!LiveType methodsFor: 'nil - private' stamp: 'HAW 22/Dec/2026, 12:14:31 am (UTC)'!
addNilTo: classes ifItUnderstands: aSelector

	^(UndefinedObject canUnderstand: aSelector)
		ifTrue: [ classes copyWith: UndefinedObject ]
		ifFalse: [ classes ]! !

!LiveType methodsFor: 'testing' stamp: 'HAW 22/Dec/2026, 2:18:10 pm (UTC)'!
canBeKindOf: aClass

	^self classes anySatisfy: [ :aClassOfTheType | aClassOfTheType includesBehavior: aClass ]! !

!LiveType methodsFor: 'testing' stamp: 'HAW 22/Dec/2026, 2:18:59 pm (UTC)'!
canBeMemberOf: aClass

	^self classes includes: aClass! !

!LiveType methodsFor: 'refactoring' stamp: 'HAW 22/Dec/2026, 3:35:15 pm (UTC)'!
classesToRefactorImplementorsOf: aSelector

	^self classes! !

!LiveType class methodsFor: 'instance creation' stamp: 'HAW 18/Dec/2026, 7:22:49 pm (UTC)'!
for: aCollectionOfTypes

	| nonNilType |

	nonNilType := self forNonNilTypes: (aCollectionOfTypes copyWithout: UndefinedObject).

	^aCollectionOfTypes includesNil
		ifTrue: [ nonNilType orNil ]
		ifFalse: [ nonNilType ]! !

!LiveType class methodsFor: 'instance creation' stamp: 'HAW 30/Sep/2026, 4:39:53 pm (UTC)'!
unionOf: aCollectionOfLiveTypes

	| distinctTypes |

	distinctTypes := aCollectionOfLiveTypes withoutDuplicates.
	distinctTypes ifEmpty: [ ^EmptyLiveType new ].

	^distinctTypes size = 1
		ifTrue: [ distinctTypes anyOne ]
		ifFalse: [ UnionLiveType of: distinctTypes ]! !

!LiveType class methodsFor: 'instance creation - private' stamp: 'HAW 12/Sep/2026, 11:03:17 pm (UTC)'!
forManyClasses: aCollectionOfClasses

	| commonSuperclass |

	commonSuperclass := aCollectionOfClasses commonSuperclass.

	^(commonSuperclass inheritsFrom: Object)
		ifTrue: [ CommonSuperclassLiveType of: aCollectionOfClasses inheritingFrom: commonSuperclass ]
		ifFalse: [ StructuralLiveType of: aCollectionOfClasses ]! !

!LiveType class methodsFor: 'instance creation - private' stamp: 'HAW 18/Dec/2026, 8:16:13 pm (UTC)'!
forNonNilTypes: aCollectionOfTypes

	aCollectionOfTypes ifEmpty: [ ^EmptyLiveType new ].
	aCollectionOfTypes size = 1 ifTrue: [ ^aCollectionOfTypes anyOne asLiveType ].

	^self forManyClasses: aCollectionOfTypes! !

!ClassLiveType methodsFor: 'initialization' stamp: 'HAW 12/Sep/2026, 10:56:01 pm (UTC)'!
initializeOf: aClass

	class := aClass! !

!ClassLiveType methodsFor: 'printing' stamp: 'HAW 12/Sep/2026, 10:56:01 pm (UTC)'!
printNameOn: aStream

	aStream nextPutAll: class typeName! !

!ClassLiveType methodsFor: 'accessing' stamp: 'HAW 13/Sep/2026, 11:51:18 pm (UTC)'!
classes

	^{ class }! !

!ClassLiveType methodsFor: 'accessing' stamp: 'HAW 13/Sep/2026, 11:54:26 pm (UTC)'!
selectors

	^class allSelectorsBelowObject! !

!ClassLiveType methodsFor: 'displaying' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
addTo: aTypesDisplay

	aTypesDisplay addType: class! !

!ClassLiveType methodsFor: 'common superclass' stamp: 'HAW 28/Dec/2026, 6:29:17 pm (UTC)'!
commonSuperclassIfNone: aNoneBlock

	^class! !

!ClassLiveType methodsFor: 'common superclass' stamp: 'HAW 20/Dec/2026, 4:34:25 pm (UTC)'!
withCommonSuperclassDo: aCommonSuperclassBlock ifNone: aNoneBlock ifUnknown: anUnknownBlock

	^(class inheritsFrom: Object)
		ifTrue: [ aCommonSuperclassBlock value: class value: self classes ]
		ifFalse: [ aNoneBlock value: self selectors value: self classes ]! !

!ClassLiveType class methodsFor: 'instance creation' stamp: 'HAW 12/Sep/2026, 10:56:01 pm (UTC)'!
of: aClass

	^self new initializeOf: aClass! !

!DynamicType methodsFor: 'name' stamp: 'HAW 19/Feb/2019, 9:01:03 pm (UTC)'!
typeName

	self subclassResponsibility ! !

!DynamicType methodsFor: 'type convertion' stamp: 'HAW 19/Dec/2026, 7:34:55 pm (UTC)'!
asLiveType

	^self! !

!DynamicType methodsFor: 'type convertion' stamp: 'HAW 16/Jan/2019, 3:26:07 am (UTC)'!
asTypeFor: aReceiverType

	self subclassResponsibility ! !

!DynamicType methodsFor: 'printing' stamp: 'HAW 19/Dec/2026, 7:34:55 pm (UTC)'!
printNameOn: aStream

	aStream nextPutAll: self typeName! !

!DynamicType methodsFor: 'to do' stamp: 'HAW 16/Jan/2019, 3:38:10 am (UTC)'!
TO_DO

"
should it be used only as message return type? it looks like...
Should I call it MetaReturnType?

"! !

!DynamicType methodsFor: 'accessing' stamp: 'HAW 19/Dec/2026, 7:34:55 pm (UTC)'!
classes

	^#()! !

!DynamicType methodsFor: 'displaying' stamp: 'HAW 19/Dec/2026, 7:34:55 pm (UTC)'!
addTo: aTypesDisplay

	aTypesDisplay addType: self! !

!DynamicType methodsFor: 'common superclass' stamp: 'HAW 28/Dec/2026, 6:30:43 pm (UTC)'!
commonSuperclassIfNone: aNoneBlock

	^aNoneBlock value! !

!ClassType methodsFor: 'type convertion' stamp: 'HAW 28/Jun/2020, 8:27:55 pm (UTC)'!
asTypeFor: aReceiverType

	^((`Set with: Behavior with: ClassDescription with: Class with: Metaclass`) includes: aReceiverType)
		ifTrue: [ Metaclass ]
		ifFalse: [ aReceiverType class ]
	! !

!ClassType methodsFor: 'name' stamp: 'HAW 19/Feb/2019, 9:01:23 pm (UTC)'!
typeName

	^'class'! !

!InstanceType methodsFor: 'type convertion' stamp: 'HAW 12/Aug/2019, 6:13:17 pm (UTC)'!
asTypeFor: aReceiverType

	^aReceiverType isMeta
		ifTrue: [ aReceiverType soleInstance ]
		ifFalse: [
			(aReceiverType = Behavior or: [ aReceiverType = ClassDescription or: [ aReceiverType = Class or: [ aReceiverType = Metaclass ]]])
				ifTrue: [ aReceiverType ]
				ifFalse: [ self error: self class onlyBehaviorsCanBeConvertedToInstanceTypeErrorDescription ]]

			! !

!InstanceType methodsFor: 'name' stamp: 'HAW 19/Feb/2019, 9:01:48 pm (UTC)'!
typeName

	^'instance'! !

!InstanceType class methodsFor: 'error description' stamp: 'HAW 12/Aug/2019, 6:03:16 pm (UTC)'!
onlyBehaviorsCanBeConvertedToInstanceTypeErrorDescription

	^'Only behaviors can be converted by instance type'! !

!SelfType methodsFor: 'type convertion' stamp: 'HAW 16/Jan/2019, 1:56:59 am (UTC)'!
asTypeFor: aReceiverType

	^aReceiverType ! !

!SelfType methodsFor: 'name' stamp: 'HAW 19/Feb/2019, 9:02:15 pm (UTC)'!
typeName

	^'self'! !

!EmptyLiveType methodsFor: 'printing' stamp: 'HAW 12/Sep/2026, 10:55:06 pm (UTC)'!
printNameOn: aStream

	aStream nextPut: $?! !

!EmptyLiveType methodsFor: 'printing' stamp: 'HAW 12/Sep/2026, 11:08:48 pm (UTC)'!
printNilableNameOn: aStream

	aStream nextPutAll: 'nil'! !

!EmptyLiveType methodsFor: 'accessing' stamp: 'HAW 13/Sep/2026, 11:51:18 pm (UTC)'!
classes

	^#()! !

!EmptyLiveType methodsFor: 'union' stamp: 'HAW 30/Sep/2026, 4:39:53 pm (UTC)'!
unitedTypes

	^#()! !

!EmptyLiveType methodsFor: 'displaying' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
addNilableTo: aTypesDisplay

	aTypesDisplay addType: UndefinedObject! !

!EmptyLiveType methodsFor: 'displaying' stamp: 'HAW 19/Dec/2026, 6:36:45 pm (UTC)'!
addTo: aTypesDisplay

	aTypesDisplay addNoTypeInfo! !

!EmptyLiveType methodsFor: 'common superclass' stamp: 'HAW 28/Dec/2026, 6:29:57 pm (UTC)'!
commonSuperclassIfNone: aNoneBlock

	^aNoneBlock value! !

!EmptyLiveType methodsFor: 'common superclass' stamp: 'HAW 20/Dec/2026, 4:34:25 pm (UTC)'!
withCommonSuperclassDo: aCommonSuperclassBlock ifNone: aNoneBlock ifUnknown: anUnknownBlock

	^anUnknownBlock value! !

!EmptyLiveType methodsFor: 'common superclass' stamp: 'HAW 20/Dec/2026, 4:34:25 pm (UTC)'!
withNilableCommonSuperclassDo: aCommonSuperclassBlock ifNone: aNoneBlock ifUnknown: anUnknownBlock

	^aCommonSuperclassBlock value: UndefinedObject value: { UndefinedObject }! !

!EmptyLiveType methodsFor: 'nil - private' stamp: 'HAW 22/Dec/2026, 12:14:31 am (UTC)'!
addNilTo: classes ifItUnderstands: aSelector

	^{ UndefinedObject }! !

!ManyClassesLiveType methodsFor: 'printing' stamp: 'HAW 12/Sep/2026, 11:10:05 pm (UTC)'!
printClassesOn: aStream

	self printClassesOn: aStream upTo: classes size! !

!ManyClassesLiveType methodsFor: 'printing' stamp: 'HAW 19/Dec/2026, 4:28:36 pm (UTC)'!
printClassesOn: aStream upTo: aNumberOfClasses

	| classesToList |

	classesToList := classes firstAvailable: aNumberOfClasses.
	aStream nextPutAll: ' # '.
	classesToList
		do: [ :aClass | aStream nextPutAll: aClass typeName ]
		separatedBy: [ aStream nextPutAll: ' | ' ].
	classesToList size < classes size ifTrue: [ aStream nextPutAll: ' | ...' ]! !

!ManyClassesLiveType methodsFor: 'printing' stamp: 'HAW 20/Dec/2026, 10:45:54 pm (UTC)'!
printReducedClassesOn: aStream

	self printClassesOn: aStream upTo: 5! !

!ManyClassesLiveType methodsFor: 'accessing' stamp: 'HAW 13/Sep/2026, 11:51:18 pm (UTC)'!
classes

	^classes copy! !

!ManyClassesLiveType methodsFor: 'accessing' stamp: 'HAW 13/Sep/2026, 11:55:44 pm (UTC)'!
selectors

	^classes
		inject: classes anyOne allSelectorsBelowObject
		into: [ :commonSelectors :aClass | commonSelectors intersection: aClass allSelectorsBelowObject ]! !

!ManyClassesLiveType methodsFor: 'displaying' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
addTo: aTypesDisplay

	aTypesDisplay
		addCommonSelectors;
		addTypes: classes! !

!ManyClassesLiveType methodsFor: 'common superclass' stamp: 'HAW 28/Dec/2026, 6:29:36 pm (UTC)'!
commonSuperclassIfNone: aNoneBlock

	^classes commonSuperclass! !

!ManyClassesLiveType methodsFor: 'common superclass' stamp: 'HAW 20/Dec/2026, 4:34:25 pm (UTC)'!
withCommonSuperclassDo: aCommonSuperclassBlock ifNone: aNoneBlock ifUnknown: anUnknownBlock

	^aNoneBlock value: self selectors value: self classes! !

!CommonSuperclassLiveType methodsFor: 'initialization' stamp: 'HAW 12/Sep/2026, 10:57:17 pm (UTC)'!
initializeOf: aCollectionOfClasses inheritingFrom: aCommonSuperclass

	classes := aCollectionOfClasses.
	commonSuperclass := aCommonSuperclass! !

!CommonSuperclassLiveType methodsFor: 'printing' stamp: 'HAW 12/Sep/2026, 10:57:17 pm (UTC)'!
printNameOn: aStream

	aStream nextPutAll: commonSuperclass typeName! !

!CommonSuperclassLiveType methodsFor: 'printing' stamp: 'HAW 20/Dec/2026, 10:43:22 pm (UTC)'!
printReducedClassesOn: aStream

	aStream nextPutAll: ' # ... '! !

!CommonSuperclassLiveType methodsFor: 'displaying' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
addTo: aTypesDisplay

	aTypesDisplay
		addCommonSuperclass: commonSuperclass;
		addTypes: classes! !

!CommonSuperclassLiveType methodsFor: 'common superclass' stamp: 'HAW 28/Dec/2026, 6:28:59 pm (UTC)'!
commonSuperclassIfNone: aNoneBlock

	^commonSuperclass! !

!CommonSuperclassLiveType methodsFor: 'common superclass' stamp: 'HAW 20/Dec/2026, 4:34:25 pm (UTC)'!
withCommonSuperclassDo: aCommonSuperclassBlock ifNone: aNoneBlock ifUnknown: anUnknownBlock

	^aCommonSuperclassBlock value: commonSuperclass value: self classes! !

!CommonSuperclassLiveType methodsFor: 'implementors' stamp: 'HAW 21/Dec/2026, 7:01:57 pm (UTC)'!
classesToFindImplementorsOf: aSelector

	^{ commonSuperclass }! !

!CommonSuperclassLiveType methodsFor: 'senders' stamp: 'HAW 22/Dec/2026, 12:13:37 am (UTC)'!
classesToFindSendersOf: aSelector

	^(commonSuperclass canUnderstand: aSelector)
		ifTrue: [ { commonSuperclass } ]
		ifFalse: [ classes ]! !

!CommonSuperclassLiveType class methodsFor: 'instance creation' stamp: 'HAW 12/Sep/2026, 10:57:17 pm (UTC)'!
of: aCollectionOfClasses inheritingFrom: aCommonSuperclass

	^self new initializeOf: aCollectionOfClasses asArray inheritingFrom: aCommonSuperclass! !

!StructuralLiveType methodsFor: 'initialization' stamp: 'HAW 12/Sep/2026, 11:02:04 pm (UTC)'!
initializeOf: aCollectionOfClasses

	classes := aCollectionOfClasses! !

!StructuralLiveType methodsFor: 'printing' stamp: 'HAW 12/Sep/2026, 11:02:04 pm (UTC)'!
printNameOn: aStream

	aStream nextPutAll: 'any'! !

!StructuralLiveType class methodsFor: 'instance creation' stamp: 'HAW 12/Sep/2026, 11:02:04 pm (UTC)'!
of: aCollectionOfClasses

	^self new initializeOf: aCollectionOfClasses asArray! !

!UnionLiveType methodsFor: 'initialization' stamp: 'HAW 13/Sep/2026, 11:51:18 pm (UTC)'!
initializeOf: aCollectionOfLiveTypes withClasses: aCollectionOfClasses

	types := aCollectionOfLiveTypes.
	classes := aCollectionOfClasses! !

!UnionLiveType methodsFor: 'printing' stamp: 'HAW 13/Sep/2026, 11:51:18 pm (UTC)'!
printNameOn: aStream

	types
		do: [ :aLiveType | aLiveType printNameOn: aStream ]
		separatedBy: [ aStream nextPutAll: ' | ' ]! !

!UnionLiveType methodsFor: 'comparing' stamp: 'HAW 30/Sep/2026, 4:39:16 pm (UTC)'!
= anObject

	^self class = anObject class and: [ types asSet = anObject unitedTypes asSet ]! !

!UnionLiveType methodsFor: 'comparing' stamp: 'HAW 19/Dec/2026, 12:44:12 pm (UTC)'!
hash

	^types inject: self class hash into: [ :combinedHash :aLiveType | combinedHash bitXor: aLiveType hash ]! !

!UnionLiveType methodsFor: 'union' stamp: 'HAW 30/Sep/2026, 4:39:16 pm (UTC)'!
unitedTypes

	^types copy! !

!UnionLiveType class methodsFor: 'instance creation' stamp: 'HAW 13/Sep/2026, 11:51:18 pm (UTC)'!
of: aCollectionOfLiveTypes

	^self new initializeOf: aCollectionOfLiveTypes asArray withClasses: (self classesOfAll: aCollectionOfLiveTypes)! !

!UnionLiveType class methodsFor: 'instance creation - private' stamp: 'HAW 13/Sep/2026, 11:51:18 pm (UTC)'!
classesOfAll: aCollectionOfLiveTypes

	^Array streamContents: [ :aStream | aCollectionOfLiveTypes do: [ :aLiveType | aStream nextPutAll: aLiveType classes ]]! !

!NilableLiveType methodsFor: 'initialization' stamp: 'HAW 12/Sep/2026, 11:06:18 pm (UTC)'!
initializeOf: aLiveType

	type := aLiveType! !

!NilableLiveType methodsFor: 'printing' stamp: 'HAW 12/Sep/2026, 11:06:18 pm (UTC)'!
printClassesOn: aStream

	type printClassesOn: aStream! !

!NilableLiveType methodsFor: 'printing' stamp: 'HAW 12/Sep/2026, 11:10:05 pm (UTC)'!
printClassesOn: aStream upTo: aNumberOfClasses

	type printClassesOn: aStream upTo: aNumberOfClasses! !

!NilableLiveType methodsFor: 'printing' stamp: 'HAW 12/Sep/2026, 11:08:48 pm (UTC)'!
printNameOn: aStream

	type printNilableNameOn: aStream! !

!NilableLiveType methodsFor: 'printing' stamp: 'HAW 20/Dec/2026, 10:43:22 pm (UTC)'!
printReducedClassesOn: aStream

	type printReducedClassesOn: aStream! !

!NilableLiveType methodsFor: 'accessing' stamp: 'HAW 13/Sep/2026, 11:51:18 pm (UTC)'!
classes

	^type classes copyWith: UndefinedObject! !

!NilableLiveType methodsFor: 'accessing' stamp: 'HAW 14/Sep/2026, 12:04:11 am (UTC)'!
selectors

	^type selectors! !

!NilableLiveType methodsFor: 'union' stamp: 'HAW 30/Sep/2026, 4:33:29 pm (UTC)'!
union: aLiveType

	^(type union: aLiveType) orNil! !

!NilableLiveType methodsFor: 'union - private' stamp: 'HAW 30/Sep/2026, 4:39:53 pm (UTC)'!
unionPrecededBy: aLiveType

	^(aLiveType union: type) orNil! !

!NilableLiveType methodsFor: 'nil' stamp: 'HAW 30/Sep/2026, 4:33:29 pm (UTC)'!
orNil

	^self! !

!NilableLiveType methodsFor: 'nil' stamp: 'HAW 30/Sep/2026, 4:36:51 pm (UTC)'!
withoutNil

	^type! !

!NilableLiveType methodsFor: 'comparing' stamp: 'HAW 30/Sep/2026, 4:36:51 pm (UTC)'!
= anObject

	^self class = anObject class and: [ type = anObject withoutNil ]! !

!NilableLiveType methodsFor: 'comparing' stamp: 'HAW 19/Dec/2026, 12:44:12 pm (UTC)'!
hash

	^self class hash bitXor: type hash! !

!NilableLiveType methodsFor: 'displaying' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
addTo: aTypesDisplay

	type addNilableTo: aTypesDisplay! !

!NilableLiveType methodsFor: 'common superclass' stamp: 'HAW 28/Dec/2026, 6:30:15 pm (UTC)'!
commonSuperclassIfNone: aNoneBlock

	^type commonSuperclassIfNone: aNoneBlock! !

!NilableLiveType methodsFor: 'common superclass' stamp: 'HAW 20/Dec/2026, 4:34:25 pm (UTC)'!
withCommonSuperclassDo: aCommonSuperclassBlock ifNone: aNoneBlock ifUnknown: anUnknownBlock

	^type
		withNilableCommonSuperclassDo: aCommonSuperclassBlock
		ifNone: aNoneBlock
		ifUnknown: anUnknownBlock! !

!NilableLiveType methodsFor: 'implementors' stamp: 'HAW 22/Dec/2026, 12:14:44 am (UTC)'!
classesToFindImplementorsOf: aSelector

	^type addNilTo: (type classesToFindImplementorsOf: aSelector) ifItUnderstands: aSelector! !

!NilableLiveType methodsFor: 'senders' stamp: 'HAW 22/Dec/2026, 12:14:31 am (UTC)'!
classesToFindSendersOf: aSelector

	^type addNilTo: (type classesToFindSendersOf: aSelector) ifItUnderstands: aSelector! !

!NilableLiveType methodsFor: 'refactoring' stamp: 'HAW 22/Dec/2026, 3:35:15 pm (UTC)'!
classesToRefactorImplementorsOf: aSelector

	^type addNilTo: (type classesToRefactorImplementorsOf: aSelector) ifItUnderstands: aSelector! !

!NilableLiveType class methodsFor: 'instance creation' stamp: 'HAW 12/Sep/2026, 11:06:18 pm (UTC)'!
of: aLiveType

	^self new initializeOf: aLiveType! !

!LiveTyping class methodsFor: 'initialization-methods' stamp: 'HAW 16/Dec/2026, 12:17:05 am (UTC)'!
checkRedefinedMethodsDidNotChange

	self
		checkTimeStampOf: ContextPart>>#popIntoTemporaryVariable: is: 'eem 29/Mar/2017, 3:48:00 pm (UTC)';
		checkTimeStampOf: ContextPart>>#return:from: is: 'jar 5/Nov/2025, 2:06:39 am (UTC)';
		checkTimeStampOf: ContextPart>>#storeIntoRemoteTemp:inVectorAt: is: 'eem 12/May/2009, 4:05:00 pm (UTC)'! !

!LiveTyping class methodsFor: 'initialization-methods' stamp: 'HAW 18/Dec/2025, 7:33:05 pm (UTC)'!
checkTimeStampOf: aMethod is: expectedTimeStamp

	aMethod authorAndStampAsSaved = expectedTimeStamp ifFalse: [ self error: aMethod classAndSelector, ' has changed' ].! !

!LiveTyping class methodsFor: 'initialization-methods' stamp: 'HAW 23/Nov/2026, 5:12:56 pm (UTC)'!
compile: aNewSourceCode in: aClass ifOriginalSourceCodeIs: anOriginalSourceCode

	| newSourceCodeMethodNode originalSourceMethodNode |

	newSourceCodeMethodNode := aClass methodNodeFor: aNewSourceCode.
	originalSourceMethodNode := aClass methodNodeFor: anOriginalSourceCode.

	newSourceCodeMethodNode selector = originalSourceMethodNode selector ifFalse: [ self error: 'New source code selector is not equal to original source code selector' ].
	(aClass sourceCodeAt: originalSourceMethodNode selector) = anOriginalSourceCode ifFalse: [ self error: 'Current source code of ', aClass name, '>>', originalSourceMethodNode selector, ' is not equal to the expected one' ].

	self compileFlushingChangesFile: aNewSourceCode in: aClass! !

!LiveTyping class methodsFor: 'initialization-methods' stamp: 'HAW 9/Jan/2026, 7:04:38 pm (UTC)'!
compileAfterInstallMethods

	"I do not use cascade message to be able to evaluate each collaboration separately for debugging pourposes - Hernan"
	self
		compile: self addAndClassifySelectorStep1SourceCode
		in: ClassDescription
		ifOriginalSourceCodeIs: self addAndClassifySelectorOriginalSourceCode.
	self
		compile: self compileClassifiedWithStampNotifyingLogSourceSourceCode
		in: ClassDescription
		ifOriginalSourceCodeIs: self compileClassifiedWithStampNotifyingLogSourceOriginalSourceCode.
	self
		compile: self addAndClassifySelectorStep2SourceCode
		in: ClassDescription
		ifOriginalSourceCodeIs: self addAndClassifySelectorStep1SourceCode.
	self compile: self doneCompilingSourceCode
		in: ClassDescription
		ifOriginalSourceCodeIs: self doneCompilingOriginalSourceCode.
	self
		compile: self unloadSourceCode
		in: Class
		ifOriginalSourceCodeIs: self unloadOriginalSourceCode.
	self
		compile: self recompileFromSourceCode
		in: Behavior
		ifOriginalSourceCodeIs: self recompileFromOriginalSourceCode.
	self
		compile: self setSenderReceiverMethodArgumentsSourceCode
		in: MethodContext
		ifOriginalSourceCodeIs: self setSenderReceiverMethodArgumentsOriginalSourceCode.
	self
		compile: self blockReturnTopSourceCode
		in: MethodContext
		ifOriginalSourceCodeIs: self blockReturnTopOriginalSourceCode
! !

!LiveTyping class methodsFor: 'initialization-methods' stamp: 'HAW 23/Nov/2026, 5:17:24 pm (UTC)'!
compileFlushingChangesFile: aNewSourceCode in: aClass

	^[ aClass compile: aNewSourceCode ]
		on: InMidstOfFileinNotification
		do: [ :aNotification | aNotification resume: false ]! !

!LiveTyping class methodsFor: 'initialization-methods' stamp: 'HAW 28/Nov/2018, 4:24:26 pm (UTC)'!
defineInstVarNamed: anInstVarName in: aClass

	(aClass definesInstanceVariableNamed: anInstVarName ) ifFalse: [ aClass addInstVarName: anInstVarName ]! !

!LiveTyping class methodsFor: 'initialization-methods' stamp: 'HAW 28/Feb/2019, 9:51:53 pm (UTC)'!
modifyAdditionalMethodStateShape

	#('variablesRawTypes' 'returnRawTypes' 'remoteVectorRawTypes' 'variableNameToTypeIndex' 'variableNameToRemoteVectorTypeIndex')
		do: [ :aVariableName | self defineInstVarNamed: aVariableName  in: AdditionalMethodState ]! !

!LiveTyping class methodsFor: 'initialization-methods' stamp: 'HAW 27/Jan/2022, 6:59:41 pm (UTC)'!
modifyClassDescriptionShape

	[[ SystemChangeNotifier uniqueInstance doSilently: [ self defineInstVarNamed: 'instanceVariablesRawTypes' in: ClassDescription ]]
		on: Warning do: [ :aWarning | aWarning resume ]]
		on: Error do: [ :anError | anError return: nil ]
! !

!LiveTyping class methodsFor: 'initialization-methods' stamp: 'HAW 16/Sep/2026, 12:03:24 am (UTC)'!
registerRefactoringAppliers

	RefactoringApplier
		registerRenameSelectorApplier: RenameSelectorWithActualScopeApplier;
		registerAddParameterApplier: AddParameterWithActualScopeApplier;
		registerRemoveParameterApplier: RemoveParameterWithActualScopeApplier;
		registerExtractAsParameterApplier: ExtractAsParameterWithActualScopeApplier;
		registerChangeKeywordsSelectorOrderApplier: ChangeKeywordsSelectorOrderWithActualScopeApplier;
		registerMoveToInstanceOrClassMethodApplier: MoveToInstanceOrClassMethodWithActualScopeApplier! !

!LiveTyping class methodsFor: 'initialization' stamp: 'HAW 23/Nov/2026, 5:17:07 pm (UTC)'!
initialize

	Utilities informUser: 'Initializing live typing' during: [ self initializeLiveTyping ].! !

!LiveTyping class methodsFor: 'initialization' stamp: 'HAW 9/Aug/2026, 10:43:51 pm (UTC)'!
initializeLiveTyping

	"HERNAN!!!! Do not convert this to cascade message. It is like that to be able to
	send each message alone for debugging porpouses - Hernan"
	self modifyClassDescriptionShape.
	self modifyAdditionalMethodStateShape.
	self checkRedefinedMethodsDidNotChange.
	self compileAfterInstallMethods.
	self initializeTypeInformation.
	self registerRefactoringAppliers.
	self initializeMenues.
	
	CompiledMethod useV3Bytecodes ! !

!LiveTyping class methodsFor: 'initialization' stamp: 'HAW 29/Apr/2025, 12:17:35 am (UTC)'!
initializeMenues

	BrowserWindow registerAll: self browserWindowMenuSpecs.
	MethodSetWindow registerAll: self methodSetWindowMenuSpecs.
	DebuggerWindow registerAll: self debuggerWindowMenuSpecs.
	! !

!LiveTyping class methodsFor: 'initialization' stamp: 'HAW 29/Apr/2025, 12:24:04 am (UTC)'!
unload

	"Old method should be restored - Hernan"
	self unloadMenues! !

!LiveTyping class methodsFor: 'initialization' stamp: 'HAW 29/Apr/2025, 12:24:14 am (UTC)'!
unloadMenues

	BrowserWindow unregisterAll: self browserWindowMenuSpecs.
	MethodSetWindow unregisterAll: self methodSetWindowMenuSpecs.
	DebuggerWindow unregisterAll: self debuggerWindowMenuSpecs.
	! !

!LiveTyping class methodsFor: 'menues' stamp: 'HAW 19/Aug/2022, 9:24:20 pm (UTC)'!
aMenuLabel

	"I had to call it aMenuLabel and not just menuLabel because it has to be loaded before classListMenuOptions for
	it compile - Hernan"
	^'LiveTyping'! !

!LiveTyping class methodsFor: 'menues' stamp: 'HAW 29/Apr/2025, 12:21:45 am (UTC)'!
browserWindowMenuSpecs

	^{ 	{ #systemCatListMenuSpec. self systemCatListMenuSpecSend }.
		{ #classListMenuSpec. self classListMenuSpecSend }.
		{ #messageListMenuSpec. self messageListMenuSpecSend }.
		{ #SmalltalkEditor. self smalltalkEditorMenuSpecSend }}

	! !

!LiveTyping class methodsFor: 'menues' stamp: 'HAW 31/Dec/2024, 9:26:39 pm (UTC)'!
classListMenuSpec

	^{
		{145.		LiveTyping aMenuLabel.				nil. 	nil.			3000. 								#acceptIcon}.
		{3010. 	'Type Check'.						nil.  #model. 	#typeCheckClass.					#acceptIcon}.
		{3020. 	'Reset Types'.						nil.  #model. 	#resetClassType.					#deleteIcon}.
	}
	! !

!LiveTyping class methodsFor: 'menues' stamp: 'HAW 29/Apr/2025, 12:20:02 am (UTC)'!
classListMenuSpecSend

	^ MessageSend receiver: self selector: #classListMenuSpec! !

!LiveTyping class methodsFor: 'menues' stamp: 'HAW 29/Apr/2025, 12:19:38 am (UTC)'!
debuggerWindowMenuSpecs

	^{ { #SmalltalkEditor. self smalltalkEditorMenuSpecSend } }.


	! !

!LiveTyping class methodsFor: 'menues' stamp: 'HAW 31/Dec/2024, 9:27:38 pm (UTC)'!
messageListMenuSpec

	^{
		{105.		LiveTyping aMenuLabel.				nil. 	nil.			4000. 								#acceptIcon}.
		{4010.	'Actual Senders of it (B)'.				$B.	#window.	#browseActualSendersOfSelectedMethod. #mailForwardIcon}.
		{4020.	'Actual Implementors of it (M)'.		$M.	#window.	#browseActualImplementorsOfSelectedMethod. #developmentIcon}.
		{4030.	'Remove Method Cheking Actual Senders (X)'.	$X.		#model.	#removeMessageCheckingActualSenders. #deleteIcon}.
		{4035.	'-----' }.
		{4040. 	'Type Check'.						nil.  #model. 	#typeCheckMethod.				#acceptIcon}.
		{4050. 	'Reset Types'.						nil.  #model. 	#resetMethodTypes.				#deleteIcon}.
	}

! !

!LiveTyping class methodsFor: 'menues' stamp: 'HAW 29/Apr/2025, 12:20:23 am (UTC)'!
messageListMenuSpecSend

	^ MessageSend receiver: self selector: #messageListMenuSpec! !

!LiveTyping class methodsFor: 'menues' stamp: 'HAW 29/Apr/2025, 12:23:05 am (UTC)'!
methodSetWindowMenuSpecs

	^ { { #messageListMenuSpec. self messageListMenuSpecSend }.
		{ #SmalltalkEditor. self smalltalkEditorMenuSpecSend }}

	! !

!LiveTyping class methodsFor: 'menues' stamp: 'HAW 31/Dec/2024, 9:26:00 pm (UTC)'!
smalltalkEditorMenuSpec

	^{
		{215.	self aMenuLabel.					nil. 	nil. 			9000.							#acceptIcon}.
		{9010.	'Show Type Info (P)'.				$P. 	#editor. 	#showSelectionTypeInfo.		#helpIcon}.
		{9020.	'Actual Senders of it (B)'.			$B. 	#editor. 	#actualSendersOfIt.			#mailForwardIcon}.
		{9030.	'Actual Implementors of it (M)'.	$M. 	#editor. 	#actualImplementorsOfIt.		#developmentIcon}.
		{9040.	'Actual Local Implementors of it (L)'.	$L. 	#editor. 	#actualLocalImplementorsOfIt.		#developmentIcon}.
		{9050.	'----' }.
		{9060.	'Type Check (T)'.					$T. 	#editor. 	#typeCheckMethod.			#acceptIcon}.
		{9070.	'Reset Types'.					nil. 	#codeProvider. 	#resetMethodTypes.			#deleteIcon}.
	}
! !

!LiveTyping class methodsFor: 'menues' stamp: 'HAW 29/Apr/2025, 12:19:31 am (UTC)'!
smalltalkEditorMenuSpecSend

	^ MessageSend receiver: self selector: #smalltalkEditorMenuSpec! !

!LiveTyping class methodsFor: 'menues' stamp: 'HAW 30/Dec/2024, 10:31:06 pm (UTC)'!
systemCatListMenuSpec

	^{
		{5.		LiveTyping aMenuLabel.				nil. 	nil.			2000. 								#acceptIcon}.
		{2010. 	'Type Check'.						nil.  #model. 	#typeCheckCategory.				#acceptIcon}.
		{2020. 	'Reset Types'.						nil.  #model. 	#resetCategoryTypes.				#deleteIcon}.
	}
	! !

!LiveTyping class methodsFor: 'menues' stamp: 'HAW 29/Apr/2025, 12:19:51 am (UTC)'!
systemCatListMenuSpecSend

	^ MessageSend receiver: self selector: #systemCatListMenuSpec! !

!LiveTyping class methodsFor: 'redefined methods source code' stamp: 'HAW 23/Nov/2026, 5:09:12 pm (UTC)'!
addAndClassifySelectorOriginalSourceCode

	^'addAndClassifySelector: selector withMethod: compiledMethod inCategory: category methodTimeStamp: aTimeStampString
	"Code was just saved and compiled. Regular interactive use in a browser, FileIn, etc."

	| priorMethodOrNil priorCategoryOrNil |
	priorMethodOrNil := self compiledMethodAt: selector ifAbsent: nil.
	priorCategoryOrNil := self whichCategoryIncludesSelector: selector.
	self addSelectorSilently: selector withMethod: compiledMethod.
	SystemChangeNotifier uniqueInstance doSilently: [self organization classify: selector under: category].
	priorMethodOrNil
		ifNil: [
			SystemChangeNotifier uniqueInstance
				methodAdded: compiledMethod
				selector: selector
				inProtocol: category
				class: self
				methodTimeStamp: aTimeStampString ]
		ifNotNil: [
			SystemChangeNotifier uniqueInstance
				methodChangedFrom: priorMethodOrNil
				to: compiledMethod
				selector: selector
				inClass: self.
			category = priorCategoryOrNil ifFalse: [
				SystemChangeNotifier uniqueInstance
					selectorRecategorized: selector
					from: priorCategoryOrNil
					to: category
					inClass: self ]].'! !

!LiveTyping class methodsFor: 'redefined methods source code' stamp: 'HAW 28/Nov/2018, 5:00:01 pm (UTC)'!
addAndClassifySelectorSourceCode

	^'addAndClassifySelector: selector withMethod: compiledMethod inProtocol: category notifying: requestor

	| priorMethodOrNil priorProtocolOrNil |

	priorMethodOrNil _ self compiledMethodAt: selector ifAbsent: nil.
	priorProtocolOrNil _ self whichCategoryIncludesSelector: selector.
	self addSelectorSilently: selector withMethod: compiledMethod.
	compiledMethod initializeTypeInformation.
	SystemChangeNotifier uniqueInstance doSilently: [self organization classify: selector under: category].

	priorMethodOrNil
		ifNil: [
			SystemChangeNotifier uniqueInstance
				methodAdded: compiledMethod
				selector: selector
				inProtocol: category
				class: self
				requestor: requestor ]
		ifNotNil: [

			SystemChangeNotifier uniqueInstance
				methodChangedFrom: priorMethodOrNil
				to: compiledMethod
				selector: selector
				inClass: self
				requestor: requestor.
			category = priorProtocolOrNil ifFalse: [
				SystemChangeNotifier uniqueInstance
					selectorRecategorized: selector
					from: priorProtocolOrNil
					to: category
					inClass: self ]]'! !

!LiveTyping class methodsFor: 'redefined methods source code' stamp: 'HAW 23/Nov/2026, 5:09:12 pm (UTC)'!
addAndClassifySelectorStep1SourceCode

	^'addAndClassifySelector: nodeOrSelector withMethod: compiledMethod inCategory: category methodTimeStamp: aTimeStampString
	"Code was just saved and compiled. Regular interactive use in a browser, FileIn, etc."

	| priorMethodOrNil priorCategoryOrNil selector |

	selector := nodeOrSelector isSymbol ifTrue: [nodeOrSelector ] ifFalse: [ nodeOrSelector selector ].
	priorMethodOrNil := self compiledMethodAt: selector ifAbsent: nil.
	priorCategoryOrNil := self whichCategoryIncludesSelector: selector.
	self addSelectorSilently: selector withMethod: compiledMethod.
	compiledMethod initializeTypeInformation.

	SystemChangeNotifier uniqueInstance doSilently: [self organization classify: selector under: category].
	priorMethodOrNil
		ifNil: [
			SystemChangeNotifier uniqueInstance
				methodAdded: compiledMethod
				selector: selector
				inProtocol: category
				class: self
				methodTimeStamp: aTimeStampString ]
		ifNotNil: [
			SystemChangeNotifier uniqueInstance
				methodChangedFrom: priorMethodOrNil
				to: compiledMethod
				selector: selector
				inClass: self.
			category = priorCategoryOrNil ifFalse: [
				SystemChangeNotifier uniqueInstance
					selectorRecategorized: selector
					from: priorCategoryOrNil
					to: category
					inClass: self ]].'! !

!LiveTyping class methodsFor: 'redefined methods source code' stamp: 'HAW 23/Nov/2026, 5:09:12 pm (UTC)'!
addAndClassifySelectorStep2SourceCode

	^'addAndClassifySelector: node withMethod: compiledMethod inCategory: category methodTimeStamp: aTimeStampString
	"Code was just saved and compiled. Regular interactive use in a browser, FileIn, etc."

	| priorMethodOrNil priorCategoryOrNil selector |

	selector := node selector.
	priorMethodOrNil := self compiledMethodAt: selector ifAbsent: nil.
	priorCategoryOrNil := self whichCategoryIncludesSelector: selector.
	self addSelectorSilently: selector withMethod: compiledMethod.

	"I pass the methodNode becuase the compiledMethod needs the temps mapping to initialize its var raw types.
	So to avoid parsing and generating the code again to get the temps mapping I pass the alredy created method node - Hernan"
	compiledMethod initializeTypeInformationUsing: node.

	SystemChangeNotifier uniqueInstance doSilently: [self organization classify: selector under: category].
	priorMethodOrNil
	  ifNil: [
	    SystemChangeNotifier uniqueInstance
	      methodAdded: compiledMethod
	      selector: selector
	      inProtocol: category
	      class: self
	      methodTimeStamp: aTimeStampString ]
	  ifNotNil: [
	    SystemChangeNotifier uniqueInstance
	      methodChangedFrom: priorMethodOrNil
	      to: compiledMethod
	      selector: selector
	      inClass: self.
	    category = priorCategoryOrNil ifFalse: [
	      SystemChangeNotifier uniqueInstance
	        selectorRecategorized: selector
	        from: priorCategoryOrNil
	        to: category
	        inClass: self ]].'! !

!LiveTyping class methodsFor: 'redefined methods source code' stamp: 'HAW 28/May/2025, 4:03:01 pm (UTC)'!
blockReturnTopOriginalSourceCode

	^'blockReturnTop
	"Simulate the interpreter''s action when a ReturnTopOfStackToCaller bytecode is 
	 encountered in the receiver.  This should only happen in a closure activation."
	self assert: closureOrNil isClosure.
	^self return: self pop from: self'! !

!LiveTyping class methodsFor: 'redefined methods source code' stamp: 'HAW 17/Jul/2019, 2:14:48 am (UTC)'!
blockReturnTopSourceCode

	^'blockReturnTop

	"I do not want block returns to affect method return types that is why
	I send return:from: to super - Hernan"

	self assert: closureOrNil isClosure.
	^super return: self pop from: self'! !

!LiveTyping class methodsFor: 'redefined methods source code' stamp: 'HAW 23/Nov/2026, 5:09:12 pm (UTC)'!
compileClassifiedWithStampNotifyingLogSourceOriginalSourceCode

	^'compile: code classified: category withStamp: changeStamp methodProperties: aCollectionOrNil notifying: requestor logSource: logSource
	
	| methodAndNode selector newMethod priorMethod updatedCode |
	methodAndNode := self basicCompile: code notifying: requestor 
							trailer: self defaultMethodTrailer ifFail: [^nil].
	selector := methodAndNode selector.
	newMethod := methodAndNode method.
	priorMethod := self compiledMethodAt: selector ifAbsent: [].
	priorMethod notNil
		ifTrue: [
			(self theNonMetaClass isOkToChangeMethod: selector isMeta: self isMeta)
				ifFalse: [self error: ''Method modification not allowed'']]
		ifFalse: [
			(self theNonMetaClass isOkToAddMethod: selector isMeta: self isMeta)
				ifFalse: [self error: ''Method addition not allowed'']].

	"Any Pragmas were just added when compiling code. Add method properties now."
	aCollectionOrNil
		ifNotNil: [ aCollectionOrNil do: [ :assoc | newMethod addPragmaOrProperty: assoc]]
		ifNil: [
			"If method properties are not provided, then keep those of the existing method, if any."
			priorMethod ifNotNil: [
				priorMethod withPropertiesDo: [ :additionalMethodState |
					additionalMethodState propertiesDo: [ :assoc | newMethod addPragmaOrProperty: assoc ]] ifSelector: [ :s | ]]].

	logSource ifTrue: [
		"Re-fetching source code may be needed if, for example, some variable declaration was corrected during compilation."
		updatedCode := requestor ifNil: [code] ifNotNil: [requestor text].
		updatedCode := CodeProvider normalizeCodeForSaving: updatedCode in: self.
		methodAndNode method
			writeToChangesFile: updatedCode class: self category: category withStamp: changeStamp oldMethodOrNil: priorMethod ].
	self addAndClassifySelector: selector withMethod: newMethod inCategory: category methodTimeStamp: changeStamp.
	^ selector'! !

!LiveTyping class methodsFor: 'redefined methods source code' stamp: 'HAW 23/Nov/2026, 5:09:12 pm (UTC)'!
compileClassifiedWithStampNotifyingLogSourceSourceCode

	^'compile: code classified: category withStamp: changeStamp methodProperties: aCollectionOrNil notifying: requestor logSource: logSource
	
	| methodAndNode selector newMethod priorMethod updatedCode |
	methodAndNode := self basicCompile: code notifying: requestor 
							trailer: self defaultMethodTrailer ifFail: [^nil].
	selector := methodAndNode selector.
	newMethod := methodAndNode method.
	priorMethod := self compiledMethodAt: selector ifAbsent: [].
	priorMethod notNil
		ifTrue: [
			(self theNonMetaClass isOkToChangeMethod: selector isMeta: self isMeta)
				ifFalse: [self error: ''Method modification not allowed'']]
		ifFalse: [
			(self theNonMetaClass isOkToAddMethod: selector isMeta: self isMeta)
				ifFalse: [self error: ''Method addition not allowed'']].

	"Any Pragmas were just added when compiling code. Add method properties now."
	aCollectionOrNil
		ifNotNil: [ aCollectionOrNil do: [ :assoc | newMethod addPragmaOrProperty: assoc]]
		ifNil: [
			"If method properties are not provided, then keep those of the existing method, if any."
			priorMethod ifNotNil: [
				priorMethod withPropertiesDo: [ :additionalMethodState |
					additionalMethodState propertiesDo: [ :assoc | newMethod addPragmaOrProperty: assoc ]] ifSelector: [ :s | ]]].

	logSource ifTrue: [
		"Re-fetching source code may be needed if, for example, some variable declaration was corrected during compilation."
		updatedCode := requestor ifNil: [code] ifNotNil: [requestor text].
		updatedCode := CodeProvider normalizeCodeForSaving: updatedCode in: self.
		methodAndNode method
			writeToChangesFile: updatedCode class: self category: category withStamp: changeStamp oldMethodOrNil: priorMethod ].
	self addAndClassifySelector: methodAndNode node withMethod: newMethod inCategory: category methodTimeStamp: changeStamp.
	^ selector'! !

!LiveTyping class methodsFor: 'redefined methods source code' stamp: 'HAW 23/Feb/2019, 1:12:10 am (UTC)'!
doneCompilingOriginalSourceCode

	^'doneCompiling
	"A ClassBuilder has finished the compilation of the receiver.
	This message is a notification for a class that needs to do some
	cleanup / reinitialization after it has been recompiled."'

! !

!LiveTyping class methodsFor: 'redefined methods source code' stamp: 'HAW 7/Jan/2019, 2:14:56 pm (UTC)'!
doneCompilingSourceCode

	^'doneCompiling
	"A ClassBuilder has finished the compilation of the receiver.
	This message is a notification for a class that needs to do some
	cleanup / reinitialization after it has been recompiled."

	self withAllSubclassesDo: [ :aClass | aClass initializeInstanceVariablesRawTypes ]'

! !

!LiveTyping class methodsFor: 'redefined methods source code' stamp: 'HAW 28/Aug/2025, 6:36:29 pm (UTC)'!
recompileFromOriginalSourceCode

	^'recompile: selector from: oldClass
	"Compile the method associated with selector in the receiver''s method dictionary."
	"ar 7/10/1999: Use oldClass compiledMethodAt: not self compiledMethodAt:"
	| method trailer methodNode compiled |
	method := oldClass compiledMethodAt: selector.
	trailer := method trailer.
	methodNode := self compilerClass new
				compile: (oldClass sourceCodeAt: selector)
				in: self
				notifying: nil
				ifFail: [^ self].   "Assume OK after proceed from SyntaxError"
	selector == methodNode selector ifFalse: [self error: ''selector changed!!''].
	compiled := methodNode generate: trailer.
	(method propertyValueAt: #libraryName) ifNotNil: [ :libName |
		compiled propertyValueAt: #libraryName put: libName ].
	self addSelectorSilently: selector withMethod: compiled.
'! !

!LiveTyping class methodsFor: 'redefined methods source code' stamp: 'HAW 28/Aug/2025, 6:35:36 pm (UTC)'!
recompileFromSourceCode

	^'recompile: selector from: oldClass
	"Compile the method associated with selector in the receiver''s method dictionary."
	"ar 7/10/1999: Use oldClass compiledMethodAt: not self compiledMethodAt:"
	| method trailer methodNode compiled |
	method := oldClass compiledMethodAt: selector.
	trailer := method trailer.
	methodNode := self compilerClass new
				compile: (oldClass sourceCodeAt: selector)
				in: self
				notifying: nil
				ifFail: [^ self].   "Assume OK after proceed from SyntaxError"
	selector == methodNode selector ifFalse: [self error: ''selector changed!!''].
	compiled := methodNode generate: trailer.
	(method propertyValueAt: #libraryName) ifNotNil: [ :libName |
		compiled propertyValueAt: #libraryName put: libName ].
	self addSelectorSilently: selector withMethod: compiled.
	compiled copyTypeInformationFrom: method using: methodNode
'
	
	
! !

!LiveTyping class methodsFor: 'redefined methods source code' stamp: 'HAW 28/May/2025, 3:58:57 pm (UTC)'!
setSenderReceiverMethodArgumentsOriginalSourceCode

	^'setSender: s receiver: r method: m arguments: args 
	"Create the receiver''s initial state."

	sender := s.
	receiver := r.
	method := m.
	closureOrNil := nil.
	pc := method initialPC.
	self stackp: method numTemps.
	1 to: args size do: [:i | self at: i put: (args at: i)]'! !

!LiveTyping class methodsFor: 'redefined methods source code' stamp: 'HAW 17/Jul/2019, 2:55:46 am (UTC)'!
setSenderReceiverMethodArgumentsSourceCode

	^'setSender: s receiver: r method: m arguments: args
	"Create the receiver''s initial state."

	| parameterIndex |

	sender := s.
	receiver := r.
	method := m.
	closureOrNil := nil.
	pc := method initialPC.
	self stackp: method numTemps.
	parameterIndex := args size.
	1 to: args size do: [:i |
		method annotateTemporaryTypeOf: (self at: i put: (args at: i)) at: parameterIndex.
		parameterIndex := parameterIndex - 1. ]'! !

!LiveTyping class methodsFor: 'redefined methods source code' stamp: 'HAW 23/Feb/2019, 1:12:30 am (UTC)'!
unloadOriginalSourceCode

	^'unload
	"Sent when a the class is removed.  Does nothing, but may be overridden by (class-side) subclasses."
	""
'! !

!LiveTyping class methodsFor: 'redefined methods source code' stamp: 'HAW 23/Feb/2019, 1:22:31 am (UTC)'!
unloadSourceCode

	^'unload
	"Sent when a the class is removed.  Does nothing, but may be overridden by (class-side) subclasses."

	self unloadFromAllRawTypes'! !

!LiveTyping class methodsFor: 'initialization-type information' stamp: 'HAW 28/Jan/2022, 9:52:36 pm (UTC)'!
addReturnTypes: types to: aSelector in: aClass

	| methodReturnTypeInfo |

	methodReturnTypeInfo := (aClass compiledMethodAt: aSelector ifAbsent: [ ^self ]) returnTypeInfo.
	"Abstract methods, quick return methods do not have a types array, that is the reason of the ifFull: .. - Hernan"
	types do: [ :type | methodReturnTypeInfo addType: type ifFull: [] ]! !

!LiveTyping class methodsFor: 'initialization-type information' stamp: 'HAW 1/May/2025, 10:41:46 pm (UTC)'!
initializeGraphicsTypeInformation

	self initializeTypeInformationOf: 'Graphics'! !

!LiveTyping class methodsFor: 'initialization-type information' stamp: 'HAW 1/May/2025, 10:50:33 pm (UTC)'!
initializeMorphicTypeInformation

	self initializeTypeInformationOf: 'Morphic'
	! !

!LiveTyping class methodsFor: 'initialization-type information' stamp: 'HAW 24/Apr/2023, 1:24:59 pm (UTC)'!
initializeTypeInformation

	ProtoObject withAllSubclassesDo: [ :aClass |
		aClass shouldLiveTypingBeDisabled
			ifTrue: [ aClass disableLiveTypingForAll ]
			ifFalse: [
				aClass initializeInstanceVariablesRawTypesWithAllInstances.
				aClass initializeMethodsTypeInformation]].

	self initializeWellKnownReturnTypes.
! !

!LiveTyping class methodsFor: 'initialization-type information' stamp: 'HAW 1/May/2025, 10:42:23 pm (UTC)'!
initializeTypeInformationOf: aCategory

	(SystemOrganization allClassesAt: aCategory) do: [ :aClass |
		aClass initializeTypeInformation.
		aClass class initializeTypeInformation ]
! !

!LiveTyping class methodsFor: 'initialization-type information' stamp: 'HAW 28/Jan/2022, 9:42:56 pm (UTC)'!
initializeWellKnownReturnTypes

	Number allSubclassesDo: [ :aClass |
		#(< <= = ~= >= >) do: [ :aSelector | self addReturnTypes: { True. False } to: aSelector in: aClass ].
		self addReturnTypes: { Float } to: #asFloat in: aClass ].

	#(bitOr: bitAnd: bitXor: bitShift:) do: [ :aSelector |
		self addReturnTypes: { SmallInteger } to: aSelector in: SmallInteger ].

	! !

!LiveTyping class methodsFor: 'initialization-browser' stamp: 'HAW 1/May/2025, 10:58:29 pm (UTC)'!
initializeBrowserAnnotations

	Preferences
		name: #methodAnnotations
		category: #programming
		value: #(timeStamp messageCategory packages changeSets).
	Preferences
		name: #classAnnotations
		category: #programming
		value: #(instanceMethodsCount classMethodsCount).
	Preferences
		name: #systemCategoryAnnotations
		category: #programming
		value: #(classCount instanceMethodsCount classMethodsCount).
! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 6/Dec/2018, 3:52:52 pm (UTC)'!
visitAssignmentNode: anAssignmentNode
	! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 19/Dec/2026, 6:50:25 pm (UTC)'!
visitBacktickNode: aBacktickNode! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 6/Dec/2018, 3:53:02 pm (UTC)'!
visitBlockNode: aBlockNode

		! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 6/Dec/2018, 3:53:22 pm (UTC)'!
visitBraceNode: aBraceNode
	! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 6/Dec/2018, 3:53:28 pm (UTC)'!
visitCascadeNode: aCascadeNode
	! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 6/Dec/2018, 9:05:29 pm (UTC)'!
visitInstanceVariableNode: anInstanceVariableNode

	typeInfo := method methodClass typeInfoOfInstanceVariableNamed: anInstanceVariableNode name ifAbsent: [ self resetTypeInfo ]
	! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 6/Dec/2018, 3:45:58 pm (UTC)'!
visitLiteralNode: aLiteralNode! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 6/Dec/2018, 3:45:58 pm (UTC)'!
visitLiteralVariableNode: aLiteralVariableNode! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 6/Dec/2018, 8:47:55 pm (UTC)'!
visitMessageNode: aMessageNode

	| implementors receiverTypes |

	receiverTypes := aMessageNode receiverOrCascadeReceiver typesIn: method addingIncompleteTypeInfoTo: Set new.
	implementors := IdentitySet new.
	receiverTypes do: [ :aType | (aType lookupSelector: aMessageNode selectorSymbol) ifNotNil: [ :implementor | implementors add: implementor ]].

	implementors size = 1 ifTrue: [ typeInfo := implementors anyOne returnTypeInfo ]! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 6/Dec/2018, 8:49:43 pm (UTC)'!
visitMessageNodeInCascade: aMessageNode

	"does it with visitMessageNode - Hernan"! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 19/Dec/2026, 6:48:42 pm (UTC)'!
visitMethodNode: aMethodNode

	"Used when cursor is in method selector - Hernan"

	self useReturnTypeInfo! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 6/Dec/2018, 3:45:58 pm (UTC)'!
visitNewArrayNode: aNewArrayNode! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 6/Dec/2018, 3:45:58 pm (UTC)'!
visitRemoteTempVectorNode: aRemoteTempVectorNode! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 19/Dec/2026, 6:48:42 pm (UTC)'!
visitReturnNode: aReturnNode

	self useReturnTypeInfo! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 6/Dec/2018, 3:45:58 pm (UTC)'!
visitSelectorNode: aSelectorNode! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 19/Dec/2026, 6:45:55 pm (UTC)'!
visitTempVariableNode: aTempVariableNode

	typeInfo := method typeInfoOfVariableNamed: aTempVariableNode name ifAbsent: [ ^self ]! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 19/Dec/2026, 6:40:54 pm (UTC)'!
visitTemporariesDeclarationNode: aTemporariesDeclarationNode! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 19/Dec/2026, 6:42:15 pm (UTC)'!
visitTemporaryDeclarationNode: aTemporaryDeclarationNode

	aTemporaryDeclarationNode variableNode accept: self! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 6/Dec/2018, 3:45:58 pm (UTC)'!
visitUndeclaredVariableNode: aVariableNode! !

!ParseNodeTypeInfo methodsFor: 'visiting' stamp: 'HAW 6/Dec/2018, 9:14:29 pm (UTC)'!
visitVariableNode: aVariableNode

! !

!ParseNodeTypeInfo methodsFor: 'type info' stamp: 'HAW 6/Dec/2018, 9:05:52 pm (UTC)'!
resetTypeInfo

	typeInfo := nil! !

!ParseNodeTypeInfo methodsFor: 'type info' stamp: 'HAW 19/Dec/2026, 6:48:42 pm (UTC)'!
useReturnTypeInfo

	typeInfo := method methodClass returnTypeInfoAt: method selector ifAbsent: [ ^self ]! !

!ParseNodeTypeInfo methodsFor: 'type info' stamp: 'HAW 6/Dec/2018, 9:16:42 pm (UTC)'!
withTypeInfoDo: aBlock ifNone: aNoneBlock

	self resetTypeInfo.
	parseNodeToAnalize accept: self.

	^typeInfo ifNotNil: aBlock ifNil: aNoneBlock.

	! !

!ParseNodeTypeInfo methodsFor: 'initialization' stamp: 'HAW 6/Dec/2018, 8:10:24 pm (UTC)'!
initializeOf: aParseNode in: aCompiledMethod

	parseNodeToAnalize := aParseNode.
	method := aCompiledMethod ! !

!ParseNodeTypeInfo class methodsFor: 'instance creation' stamp: 'HAW 6/Dec/2018, 8:09:42 pm (UTC)'!
of: aParseNode in: aCompiledMethod

	^self new initializeOf: aParseNode in: aCompiledMethod
! !

!ParseNodeTypesDisplay methodsFor: 'initialization' stamp: 'HAW 4/Apr/2019, 11:02:59 am (UTC)'!
initliazeOf: aParseNodeToAnalize in: aMethodNodeOwner definedAt: aClass

	parseNodeToAnalize := aParseNodeToAnalize.
	methodNodeOwner := aMethodNodeOwner.
	definingClass := aClass.
	methodToAnalyze := definingClass
		compiledMethodAt: methodNodeOwner selector
		ifAbsent: [ NotImplementedMethod class: definingClass selector: methodNodeOwner selector ].

! !

!ParseNodeTypesDisplay methodsFor: 'showing' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
show

	self
		calculateLiveType;
		showTypes! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 14/Dec/2018, 9:45:12 am (UTC)'!
addCrudOptions

	(ParseNodeTypeInfo of: parseNodeToAnalize in: methodToAnalyze)
		withTypeInfoDo: [ :parseNoteTypeInfo | self addCrudOptionsFor: parseNoteTypeInfo ]
		ifNone: []! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 19/Dec/2026, 6:37:56 pm (UTC)'!
addCrudOptionsFor: aTypeInfo

	lines add: labels size.

	self
		addLabel: 'Add type ...'
		icon: Theme current listAddIcon
		action: [ self addTypeTo: aTypeInfo ].
	aTypeInfo isTypesEmpty ifFalse: [ self addOptionsToRemoveTypesFrom: aTypeInfo ]! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 19/Dec/2026, 4:25:58 pm (UTC)'!
addIncompleteTypesReasons

	incompleteTypeInfoReasons ifNotEmpty: [
		lines add: labels size.
		incompleteTypeInfoReasons do: [ :anIncompleteTypeInfo | self addReason: anIncompleteTypeInfo ] ]! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
addLabel: aLabel icon: anIcon action: anAction

	labels add: aLabel.
	icons add: anIcon.
	actions add: anAction! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 19/Dec/2026, 4:27:52 pm (UTC)'!
addNumberOfTypesNotListed: aNumberOfTypes

	self
		addLabel: '... ', aNumberOfTypes printString, ' more'
		icon: nil
		action: []! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 19/Dec/2026, 6:37:56 pm (UTC)'!
addOptionsToRemoveTypesFrom: aTypeInfo

	self
		addLabel: 'Remove type ...'
		icon: Theme current listRemoveIcon
		action: [ self removeTypeFrom: aTypeInfo ].
	self
		addLabel: 'Remove all types'
		icon: Theme current deleteIcon
		action: [ self removeAllTypesFrom: aTypeInfo ]! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 19/Dec/2026, 4:25:58 pm (UTC)'!
addReason: anIncompleteTypeInfo

	self
		addLabel: anIncompleteTypeInfo reasonDescription
		icon: Theme current closeIcon
		action: [ anIncompleteTypeInfo browse ]! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 16/Jan/2019, 11:01:02 pm (UTC)'!
browseClassNamed: aName

	(Smalltalk classNamed: aName)
		ifNil: [ self inform: 'Can not browse ', aName ]
		ifNotNil: [ :aClass | BrowserWindow fullOnClass: aClass selector: nil ]! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 6/Dec/2018, 6:21:34 pm (UTC)'!
browseSelected

	| action |

	action := actions at: selectedIndex ifAbsent: [ ^self ].
	action value! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
calculateLabelsAndLines

	labels := OrderedCollection new.
	lines := OrderedCollection new.
	icons := OrderedCollection new.
	actions := OrderedCollection new.

	liveType addTo: self.
	self
		addCrudOptions;
		addIncompleteTypesReasons! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
calculateLiveType

	| reasons |

	reasons := Set new.
	liveType := parseNodeToAnalize liveTypeIn: methodToAnalyze addingIncompleteTypeInfoTo: reasons.
	incompleteTypeInfoReasons := reasons asArray! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 30/Nov/2018, 3:11:12 pm (UTC)'!
commonSelectorsOption

	^'Common selectors previous to Object'! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 19/Dec/2026, 4:27:52 pm (UTC)'!
maximumNumberOfTypesToList

	^20! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 21/Dec/2026, 11:35:11 pm (UTC)'!
showCommonSelectors

	| commonSelectors menu selectedSelectorIndex |

	commonSelectors := self commonSelectors.
	commonSelectors ifEmpty: [ ^self inform: 'There are no common selectors' ].

	menu := PopUpMenu labelArray: commonSelectors.
	selectedSelectorIndex := menu startUpWithCaption: 'Common selectors'.
	selectedSelectorIndex = 0 ifFalse: [ Smalltalk browseAllActualImplementorsOf: (commonSelectors at: selectedSelectorIndex) sentTo: liveType ]! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 19/Dec/2026, 6:51:21 pm (UTC)'!
showTypes

	self
		calculateLabelsAndLines;
		showTypesPopUp;
		browseSelected! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 19/Dec/2018, 9:30:25 pm (UTC)'!
showTypesPopUp

	| menu |

	menu := PopUpMenu labelArray: labels lines: lines icons: icons.
	selectedIndex := menu startUpWithCaption: 'Type info of ', parseNodeToAnalize nodeTypeAndIdentifierPrintString .
! !

!ParseNodeTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 6/Dec/2018, 6:38:34 pm (UTC)'!
typeIcon

	^Theme current editFindReplaceIcon! !

!ParseNodeTypesDisplay methodsFor: 'accessing' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
commonSelectors

	^liveType selectors sorted! !

!ParseNodeTypesDisplay methodsFor: 'accessing' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
labels

	self calculateLabelsAndLines.

	^(labels collect: [ :aLabel | aLabel asString ]) asArray! !

!ParseNodeTypesDisplay methodsFor: 'accessing' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
liveType

	self calculateLiveType.

	^liveType! !

!ParseNodeTypesDisplay methodsFor: 'crud' stamp: 'HAW 23/Sep/2020, 9:54:37 pm (UTC)'!
addTypeTo: aVariableTypeInfo

	| className trimmedNamed |

	className := ClassNameRequestMorph request: 'Enter type to add' orCancel: [ ^self ].
	trimmedNamed := className withBlanksTrimmed.

	(Smalltalk classNamed: trimmedNamed) ifNotNil: [ :aType |
		aVariableTypeInfo addType: aType ifFull: [ self inform: 'There is no more space to add type' ]]! !

!ParseNodeTypesDisplay methodsFor: 'crud' stamp: 'HAW 6/Dec/2018, 7:04:56 pm (UTC)'!
removeAllTypesFrom: aVariableTypeInfo

	aVariableTypeInfo removeAllTypes! !

!ParseNodeTypesDisplay methodsFor: 'crud' stamp: 'HAW 6/Dec/2018, 6:43:28 pm (UTC)'!
removeTypeFrom: aVariableTypeInfo

	| typeNamesToRemove typeNamesToRemoveIcons selectedTypeToRemoveIndex typeNameToRemove options |

	typeNamesToRemove := aVariableTypeInfo typesNames.
	typeNamesToRemoveIcons := typeNamesToRemove collect: [ :aType | self typeIcon ].

	options := PopUpMenu labelArray: typeNamesToRemove lines: #() icons: typeNamesToRemoveIcons.
	selectedTypeToRemoveIndex := options startUpWithCaption: 'Select type to remove'.

	typeNameToRemove := typeNamesToRemove at: selectedTypeToRemoveIndex ifAbsent: [ ^self ].
	aVariableTypeInfo removeType: (Smalltalk classNamed: typeNameToRemove)! !

!ParseNodeTypesDisplay methodsFor: 'showing - types' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
addCanBeNil

	self
		addLabel: 'Can be nil'
		icon: Theme current warningIcon
		action: [ self browseClassNamed: UndefinedObject name ]! !

!ParseNodeTypesDisplay methodsFor: 'showing - types' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
addCommonSelectors

	self
		addLabel: self commonSelectorsOption
		icon: Theme current spreadsheetIcon
		action: [ self showCommonSelectors ].
	lines add: labels size! !

!ParseNodeTypesDisplay methodsFor: 'showing - types' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
addCommonSuperclass: aClass

	self
		addLabel: aClass typeName
		icon: Theme current goTopIcon
		action: [ self browseClassNamed: aClass typeName ].
	lines add: labels size! !

!ParseNodeTypesDisplay methodsFor: 'showing - types' stamp: 'HAW 19/Dec/2026, 6:36:45 pm (UTC)'!
addNoTypeInfo

	self
		addLabel: 'There is no type info'
		icon: nil
		action: []! !

!ParseNodeTypesDisplay methodsFor: 'showing - types' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
addType: aType

	self
		addLabel: aType typeName
		icon: self typeIcon
		action: [ self browseClassNamed: aType typeName ]! !

!ParseNodeTypesDisplay methodsFor: 'showing - types' stamp: 'HAW 19/Dec/2026, 4:27:52 pm (UTC)'!
addTypes: aCollectionOfTypes

	| typesByName typesToList |

	typesByName := aCollectionOfTypes sorted: [ :aType :anotherType | aType typeName <= anotherType typeName ].
	typesToList := typesByName firstAvailable: self maximumNumberOfTypesToList.

	typesToList do: [ :aType | self addType: aType ].
	typesToList size < typesByName size ifTrue: [ self addNumberOfTypesNotListed: typesByName size - typesToList size ]! !

!ParseNodeTypesDisplay class methodsFor: 'instance creation' stamp: 'HAW 30/Nov/2018, 2:19:56 pm (UTC)'!
of: aParseNodeToAnalize in: aMethodNodeOwner definedAt: aClass

	^self new initliazeOf: aParseNodeToAnalize in: aMethodNodeOwner definedAt: aClass
! !

!InstanceVariableTypesDisplay methodsFor: 'initialization' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
initializeTypeInfo: anInstanceVariableTypeInfo

	instVarTypeInfo := anInstanceVariableTypeInfo.
	liveType := instVarTypeInfo liveType.
	incompleteTypeInfoReasons := #()! !

!InstanceVariableTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 3/Apr/2019, 12:28:58 am (UTC)'!
addCrudOptions

	self addCrudOptionsFor: instVarTypeInfo ! !

!InstanceVariableTypesDisplay methodsFor: 'showing - private' stamp: 'HAW 3/Apr/2019, 12:23:21 am (UTC)'!
showTypesPopUp

	| menu |

	menu := PopUpMenu labelArray: labels lines: lines icons: icons.
	selectedIndex := menu startUpWithCaption: 'Type info of inst var ', instVarTypeInfo variableName ! !

!InstanceVariableTypesDisplay class methodsFor: 'instance creation' stamp: 'HAW 11/Jul/2019, 7:03:57 pm (UTC)'!
typeInfo: anInstanceVariableTypeInfo

	^self new initializeTypeInfo: anInstanceVariableTypeInfo! !

!SenderInfo methodsFor: 'initialization' stamp: 'HAW 13/Mar/2019, 7:23:53 pm (UTC)'!
initializeOf: aSender for: aSentImplementors

	sender := aSender.
	sentImplementors := aSentImplementors.
	sureSenders := Set new.
	possibleSenders := OrderedCollection new.
! !

!SenderInfo methodsFor: 'sender' stamp: 'HAW 13/Mar/2019, 6:54:53 pm (UTC)'!
sender

	^sender! !

!SenderInfo methodsFor: 'possible senders' stamp: 'HAW 13/Mar/2019, 6:45:17 pm (UTC)'!
addPossibleSender: aPossibleSender of: aSentImplementor

	possibleSenders add: aPossibleSender ! !

!SenderInfo methodsFor: 'possible senders' stamp: 'HAW 13/Mar/2019, 6:51:17 pm (UTC)'!
hasPossibleSenders

	^possibleSenders notEmpty ! !

!SenderInfo methodsFor: 'possible senders' stamp: 'HAW 13/Mar/2019, 7:05:28 pm (UTC)'!
withPossibleMessageSendsDo: aBlock

	possibleSenders do: [ :aPossibleSender | aPossibleSender withPossibleMessageSendsDo: aBlock ]! !

!SenderInfo methodsFor: 'sure senders' stamp: 'HAW 13/Mar/2019, 6:41:32 pm (UTC)'!
addSureSenderOf: aSentImplementor

	sureSenders add: aSentImplementor! !

!SenderInfo methodsFor: 'sure senders' stamp: 'HAW 13/Mar/2019, 7:24:51 pm (UTC)'!
hasCompleteSureSenders

	^sureSenders size = sentImplementors size! !

!SenderInfo methodsFor: 'sure senders' stamp: 'HAW 13/Mar/2019, 7:25:52 pm (UTC)'!
hasPartialSureSenders

	^sureSenders size between: 1 and: sentImplementors size - 1

	! !

!SenderInfo methodsFor: 'sure senders' stamp: 'HAW 13/Mar/2019, 7:10:03 pm (UTC)'!
sureSenders

	^sureSenders! !

!SenderInfo class methodsFor: 'instance creation' stamp: 'HAW 13/Mar/2019, 7:20:49 pm (UTC)'!
of: aSender for: aSentImplementors

	^self new initializeOf: aSender for: aSentImplementors! !

!VariableTypeInfo methodsFor: 'printing' stamp: 'HAW 12/Jan/2026, 8:25:36 pm (UTC)'!
print: originalTypes on: aStream upTo: aNumberOfTypes

	| types canBeNil |

	types := originalTypes asArray.
	aStream nextPut: $<.

	types isEmpty
		ifTrue: [ aStream nextPut: $? ]
		ifFalse: [
			types size > 1 ifTrue: [
				self
					withCommonSupertypeDo: [ :aCommonSupertype | aStream nextPutAll: aCommonSupertype typeName ]
					ifGeneric: [ :aGenericType | aStream nextPutAll: 'any' ].
				aStream nextPutAll: ' # ' ].

			(types includes: UndefinedObject)
				ifTrue: [
					canBeNil := true.
					types := types reject: [ :aType | aType = UndefinedObject ]]
				ifFalse: [
					canBeNil := false ].

			aNumberOfTypes < types size
				ifTrue: [
					self printAll: (types first: aNumberOfTypes) on: aStream.
					canBeNil ifTrue: [ aStream nextPutAll: ' | can be nil !!' ].
					aStream nextPutAll: ' | ...' ]
				ifFalse: [
					self printAll: types on: aStream.
					canBeNil ifTrue: [ aStream nextPutAll: ' | can be nil !!' ]]].

	"The newLine is to avoid word wrapping, puaj!! - Hernan"
	aStream
		nextPut: $>;
		newLine
	! !

!VariableTypeInfo methodsFor: 'printing' stamp: 'HAW 20/Sep/2025, 9:08:08 pm (UTC)'!
printAll: types on: aStream

	types
		do: [:aType | aStream nextPutAll: aType typeName ]
		separatedBy: [ aStream nextPutAll: ' | ' ].

! !

!VariableTypeInfo methodsFor: 'printing' stamp: 'HAW 23/Oct/2018, 7:08:24 pm (UTC)'!
printOn: aStream

	aStream
		nextPutAll: self variableName;
		nextPutAll: ' : '.

	self printTypesOn: aStream
	! !

!VariableTypeInfo methodsFor: 'printing' stamp: 'HAW 19/Jan/2019, 10:35:54 am (UTC)'!
printTypes

	^String streamContents: [ :stream | self printTypesOn: stream ]! !

!VariableTypeInfo methodsFor: 'printing' stamp: 'HAW 11/Jul/2019, 7:57:38 pm (UTC)'!
printTypesOn: aStream

	| types |

	types := self types.

	self print: types on: aStream upTo: types size.
	! !

!VariableTypeInfo methodsFor: 'types' stamp: 'HAW 6/Dec/2018, 8:55:32 pm (UTC)'!
addType: aType

	^self addType: aType ifFull: [ self signalRawTypesIsFull]! !

!VariableTypeInfo methodsFor: 'types' stamp: 'HAW 16/Jul/2019, 8:26:23 pm (UTC)'!
addType: aType ifFull: aFullBlock

	"If rawTypes is nil, it is assumed that type can not be added and therefore it is full - Hernan"

	^rawTypes addType: aType ifFull: aFullBlock
! !

!VariableTypeInfo methodsFor: 'types' stamp: 'HAW 16/Jul/2019, 8:34:13 pm (UTC)'!
isTypesEmpty

	^rawTypes isTypesEmpty! !

!VariableTypeInfo methodsFor: 'types' stamp: 'HAW 13/Sep/2026, 10:26:43 pm (UTC)'!
liveType

	^LiveType for: self types! !

!VariableTypeInfo methodsFor: 'types' stamp: 'HAW 16/Jul/2019, 8:35:00 pm (UTC)'!
removeAllTypes

	rawTypes removeAllTypes ! !

!VariableTypeInfo methodsFor: 'types' stamp: 'HAW 6/Dec/2018, 6:46:05 pm (UTC)'!
removeType: aType

	^self removeType: aType ifAbsent: [ self signalTypeNotFound]! !

!VariableTypeInfo methodsFor: 'types' stamp: 'HAW 16/Jul/2019, 8:37:00 pm (UTC)'!
removeType: aType ifAbsent: anAbsentBlock

	^rawTypes removeType: aType ifAbsent: anAbsentBlock
! !

!VariableTypeInfo methodsFor: 'types' stamp: 'HAW 16/Jul/2019, 8:52:09 pm (UTC)'!
types

	^rawTypes types! !

!VariableTypeInfo methodsFor: 'types' stamp: 'HAW 6/Dec/2018, 8:22:29 pm (UTC)'!
typesDo: aBlock

	^self types do: aBlock ! !

!VariableTypeInfo methodsFor: 'types' stamp: 'HAW 20/Jan/2019, 11:05:00 pm (UTC)'!
typesDo: aBlock separatedBy: separatorBlock

	^self types do: aBlock separatedBy: separatorBlock! !

!VariableTypeInfo methodsFor: 'types' stamp: 'HAW 16/Oct/2018, 1:45:30 am (UTC)'!
typesIncludes: aType

	^self types includes: aType ! !

!VariableTypeInfo methodsFor: 'types' stamp: 'HAW 30/Oct/2018, 12:58:58 am (UTC)'!
typesIncludesAllOf: aTypesCollection

	^self types includesAllOf: aTypesCollection ! !

!VariableTypeInfo methodsFor: 'types' stamp: 'HAW 19/Feb/2019, 8:57:40 pm (UTC)'!
typesNames

	^(self types collect: [ :aType | aType typeName ]) sorted! !

!VariableTypeInfo methodsFor: 'types' stamp: 'HAW 16/Jul/2019, 8:51:58 pm (UTC)'!
typesSize

	^rawTypes typesSize ! !

!VariableTypeInfo methodsFor: 'common selectors' stamp: 'HAW 11/Oct/2018, 12:19:30 am (UTC)'!
commonSelectors

	^self commonSelectorsPreviousTo: nil! !

!VariableTypeInfo methodsFor: 'common selectors' stamp: 'HAW 11/Oct/2018, 12:47:10 am (UTC)'!
commonSelectorsPreviousTo: aSuperclassToExclude

	^self
		commonSelectorsPreviousTo: aSuperclassToExclude
		ifInvalidSupertype: [ :aStartingClass | self signal: aSuperclassToExclude isNotInSuperclassesOf:  aStartingClass ].! !

!VariableTypeInfo methodsFor: 'common selectors' stamp: 'HAW 16/Oct/2018, 6:21:15 pm (UTC)'!
commonSelectorsPreviousTo: aSuperclassToExclude ifInvalidSupertype: anInvalidBlock

	| types initialType commonSelectors invalidSupertypeBlock |

	self isTypesEmpty ifTrue: [ ^#() ].

	invalidSupertypeBlock :=  [ :aStartingType | ^anInvalidBlock value: aStartingType ].
	types := self types.
	initialType := types anyOne.

	commonSelectors := self selectorsOf: initialType previousTo: aSuperclassToExclude ifInvalidSupertype: invalidSupertypeBlock.
	types
		do: [ :aType |
			commonSelectors := self
				intersect: commonSelectors
				withSelectorsOf: aType
				previousTo: aSuperclassToExclude
				ifInvalidSupertype: invalidSupertypeBlock ]
		without: initialType.

	^commonSelectors ! !

!VariableTypeInfo methodsFor: 'common selectors' stamp: 'HAW 21/Oct/2018, 1:38:18 am (UTC)'!
commonSelectorsPreviousToObject

	^ self commonSelectorsPreviousTo: Object ! !

!VariableTypeInfo methodsFor: 'common selectors - private' stamp: 'HAW 11/Oct/2018, 12:51:09 am (UTC)'!
intersect: previousCommonSelectors withSelectorsOf: aStartingType previousTo: aSupertypeToExclude ifInvalidSupertype: anInvalidBlock

	|  commonSelectors |

	commonSelectors := Set new.

	self
		withSelectorsOf: aStartingType
		previousTo: aSupertypeToExclude
		do:  [ :aSelector | (previousCommonSelectors includes: aSelector) ifTrue: [ commonSelectors add: aSelector ]]
		ifInvalidSuperclass: [ :aType | ^anInvalidBlock value: aType ].

	^commonSelectors ! !

!VariableTypeInfo methodsFor: 'common selectors - private' stamp: 'HAW 15/Oct/2018, 8:31:38 pm (UTC)'!
selectorsOf: aStartingType previousTo: aSupertypeToExclude ifInvalidSupertype: anInvalidBlock

	| commonSelectors |

	commonSelectors := Set new.
	self
		withSelectorsOf: aStartingType
		previousTo: aSupertypeToExclude
		do: [ :aSelector | commonSelectors add: aSelector ]
		ifInvalidSuperclass: [ :aType | ^anInvalidBlock value: aType ].

	^commonSelectors
	! !

!VariableTypeInfo methodsFor: 'common selectors - private' stamp: 'HAW 11/Oct/2018, 12:51:53 am (UTC)'!
withSelectorsOf: aStartingType previousTo: aSupertypeToExclude do: aBlock ifInvalidSuperclass: anInvalidBlock

	| currentType |

	currentType := aStartingType.

	[ currentType = aSupertypeToExclude ] whileFalse: [
		currentType ifNil: [ ^anInvalidBlock value: aStartingType ].
		currentType selectorsDo: aBlock.
		currentType := currentType superclass ].

! !

!VariableTypeInfo methodsFor: 'common supertype' stamp: 'HAW 17/Oct/2018, 10:41:50 pm (UTC)'!
addIfNoCommonSupertypeTo: allWithNoCommonSupertype

	| commonSupertype |

	commonSupertype := self commonSupertypeIfNoTypes: [ ^self ].

	(commonSupertype = Object or: [ commonSupertype = ProtoObject ]) ifTrue: [  allWithNoCommonSupertype add: (self identifier->self types)]! !

!VariableTypeInfo methodsFor: 'common supertype' stamp: 'HAW 10/Oct/2018, 10:07:30 am (UTC)'!
commonSupertype

	^self commonSupertypeIfNoTypes: [ ProtoObject ]! !

!VariableTypeInfo methodsFor: 'common supertype' stamp: 'HAW 3/Dec/2018, 3:55:49 pm (UTC)'!
commonSupertypeIfGeneric: genericBlock

	^self withCommonSupertypeDo: [ :aCommonSupertype | aCommonSupertype ] ifGeneric: genericBlock! !

!VariableTypeInfo methodsFor: 'common supertype' stamp: 'HAW 12/Sep/2026, 10:58:11 pm (UTC)'!
commonSupertypeIfNoTypes: aBlock

	| typesWithoutNil |

	typesWithoutNil := self types reject: [ :aType | aType = UndefinedObject ].

	^typesWithoutNil ifEmpty: aBlock ifNotEmpty: [ typesWithoutNil commonSuperclass ]! !

!VariableTypeInfo methodsFor: 'common supertype' stamp: 'HAW 19/Dec/2018, 9:03:49 pm (UTC)'!
commonSupertypeOrCommonSelectorsPreviousToObjectIfGeneric

	^self commonSupertypeIfGeneric: [ :genericSuperclass | self commonSelectorsPreviousToObject ]! !

!VariableTypeInfo methodsFor: 'common supertype' stamp: 'HAW 3/Dec/2018, 3:54:22 pm (UTC)'!
withCommonSupertypeDo: doBlock ifGeneric: ifGenericBlock

	| commonSupertype block  |

	commonSupertype := self commonSupertype.
	block := (commonSupertype = Object or: [ commonSupertype = ProtoObject ])
		ifTrue: [ ifGenericBlock ]
		ifFalse: [ doBlock  ].

	^block value: commonSupertype ! !

!VariableTypeInfo methodsFor: 'initialization' stamp: 'HAW 10/Oct/2018, 12:48:09 pm (UTC)'!
initializeRawTypes: aRawTypes

	rawTypes := aRawTypes ! !

!VariableTypeInfo methodsFor: 'testing' stamp: 'HAW 16/Jul/2019, 8:56:22 pm (UTC)'!
doesStoreTypes

	^rawTypes doesStoreTypes ! !

!VariableTypeInfo methodsFor: 'testing' stamp: 'HAW 28/Dec/2026, 9:41:32 pm (UTC)'!
includesNil

	^self types includesNil! !

!VariableTypeInfo methodsFor: 'testing' stamp: 'HAW 16/Jul/2019, 8:55:39 pm (UTC)'!
isMegamorphic

	^rawTypes isMegamorphic ! !

!VariableTypeInfo methodsFor: 'exceptions' stamp: 'HAW 10/Oct/2018, 11:40:52 pm (UTC)'!
signal: aClass isNotInSuperclassesOf: anotherClass

	self error: (self class errorDescriptionFor: aClass isNotInSuperclassesOf: anotherClass)! !

!VariableTypeInfo methodsFor: 'exceptions' stamp: 'HAW 6/Dec/2018, 8:56:14 pm (UTC)'!
signalRawTypesIsFull

	self error: self class rawTypesIfFullErrorDescription! !

!VariableTypeInfo methodsFor: 'exceptions' stamp: 'HAW 6/Dec/2018, 6:46:39 pm (UTC)'!
signalTypeNotFound

	self error: self class typeNotFoundErrorDescription! !

!VariableTypeInfo methodsFor: 'identification' stamp: 'HAW 17/Oct/2018, 10:41:58 pm (UTC)'!
identifier

	self subclassResponsibility ! !

!VariableTypeInfo methodsFor: 'identification' stamp: 'HAW 27/Oct/2019, 8:49:39 pm (UTC)'!
variableName

	^'unknow variable'! !

!VariableTypeInfo methodsFor: 'megamorphic' stamp: 'HAW 17/Oct/2018, 10:52:50 pm (UTC)'!
ifMegamorphicAddTo: allMegamorphicVariables

	self isMegamorphic ifTrue: [ allMegamorphicVariables add: (self identifier -> self typesSize) ]
! !

!VariableTypeInfo class methodsFor: 'error descriptions' stamp: 'HAW 10/Oct/2018, 11:37:07 pm (UTC)'!
errorDescriptionFor: aClass isNotInSuperclassesOf: anotherClass

	^aClass name, ' in not in the superclass chain of ', anotherClass name! !

!VariableTypeInfo class methodsFor: 'error descriptions' stamp: 'HAW 6/Dec/2018, 8:56:43 pm (UTC)'!
rawTypesIfFullErrorDescription

	^'Can not add more types. Types collection is full'! !

!VariableTypeInfo class methodsFor: 'error descriptions' stamp: 'HAW 6/Dec/2018, 6:47:32 pm (UTC)'!
typeNotFoundErrorDescription

	^'Type not found'! !

!VariableTypeInfo class methodsFor: 'types' stamp: 'HAW 16/Jul/2019, 8:44:28 pm (UTC)'!
unload: aClassToUnload from: rawTypes

	rawTypes
		removeType: aClassToUnload ifAbsent: [];
		removeType: aClassToUnload class ifAbsent: []
		! !

!InstanceVariableTypeInfo methodsFor: 'identification' stamp: 'HAW 23/Oct/2018, 2:22:19 pm (UTC)'!
identifier

	^class->self variableName ! !

!InstanceVariableTypeInfo methodsFor: 'identification' stamp: 'HAW 19/Feb/2019, 2:54:01 pm (UTC)'!
variableName

	^variableName ! !

!InstanceVariableTypeInfo methodsFor: 'initialization' stamp: 'HAW 19/Feb/2019, 2:54:01 pm (UTC)'!
addTypeFrom: anInstance

	| instVarType |

	instVarType := (anInstance instVarNamed: variableName) class.
	self addType: instVarType ifFull: []! !

!InstanceVariableTypeInfo methodsFor: 'initialization' stamp: 'HAW 19/Feb/2019, 2:54:01 pm (UTC)'!
initializeOf: anInstVarName in: aClass are: aRawTypes

	variableName := anInstVarName.
	class := aClass.
	self initializeRawTypes: aRawTypes ! !

!InstanceVariableTypeInfo class methodsFor: 'as yet unclassified' stamp: 'HAW 20/Oct/2018, 7:36:20 pm (UTC)'!
of: anInstVarName in: aClass are: rawTypes

	^self new initializeOf: anInstVarName in: aClass are: rawTypes
! !

!HierarchyInstanceVariableTypeInfo methodsFor: 'testing' stamp: 'HAW 17/Oct/2018, 11:39:45 pm (UTC)'!
isMegamorphic

	^ self types size >= self maxRawTypesSize! !

!HierarchyInstanceVariableTypeInfo methodsFor: 'types' stamp: 'HAW 19/Feb/2019, 2:54:01 pm (UTC)'!
allSubclassesTypesPlus: thisClassTypes

	| typesWithAllSubclasses |

	typesWithAllSubclasses := Set withAll: thisClassTypes.

	class allSubclassesDo: [ :aSubclass | | subclassTypes |
		subclassTypes := (aSubclass instanceVariablesTypes localTypeInfoOf: variableName) types.
		typesWithAllSubclasses addAll: subclassTypes ].

	^typesWithAllSubclasses! !

!HierarchyInstanceVariableTypeInfo methodsFor: 'types' stamp: 'HAW 17/Oct/2018, 11:41:28 pm (UTC)'!
isTypesEmpty

	^self types isEmpty! !

!HierarchyInstanceVariableTypeInfo methodsFor: 'types' stamp: 'HAW 19/Feb/2019, 2:54:01 pm (UTC)'!
maxRawTypesSize

	^(class withAllSubclasses collect: [ :aSubclass | aSubclass instanceVariableRawTypesSizeFor: variableName ]) max! !

!HierarchyInstanceVariableTypeInfo methodsFor: 'types' stamp: 'HAW 27/Aug/2026, 8:46:42 pm (UTC)'!
types

	| thisClassTypes |

	thisClassTypes := super types.

	^ class hasSubclasses 
		ifTrue: [ self allSubclassesTypesPlus: thisClassTypes ]
		ifFalse: [ thisClassTypes ]
		! !

!HierarchyInstanceVariableTypeInfo methodsFor: 'types' stamp: 'HAW 20/Oct/2018, 7:12:18 pm (UTC)'!
typesSize

	^self types size! !

!MethodVariableTypeInfo methodsFor: 'identification' stamp: 'HAW 23/Oct/2018, 2:22:07 pm (UTC)'!
identifier

	^method -> self variableName ! !

!MethodVariableTypeInfo methodsFor: 'identification' stamp: 'HAW 19/Feb/2019, 2:53:46 pm (UTC)'!
variableName

	^variableName ! !

!MethodVariableTypeInfo methodsFor: 'initialization' stamp: 'HAW 28/Feb/2019, 7:44:30 pm (UTC)'!
initializeOf: aVarName in: aCompiledMethod are: aRawTypes

	variableName := aVarName.
	method := aCompiledMethod.
	self initializeRawTypes: aRawTypes ! !

!MethodVariableTypeInfo class methodsFor: 'instance creation' stamp: 'HAW 28/Feb/2019, 7:44:11 pm (UTC)'!
of: aVarName in: aCompiledMethod are: rawTypes

	^self new initializeOf: aVarName in: aCompiledMethod are: rawTypes
! !

!ReturnTypeInfo methodsFor: 'identification' stamp: 'HAW 23/Oct/2018, 2:22:00 pm (UTC)'!
identifier

	^method -> self variableName ! !

!ReturnTypeInfo methodsFor: 'identification' stamp: 'HAW 23/Oct/2018, 2:21:53 pm (UTC)'!
variableName

	^'^'! !

!ReturnTypeInfo methodsFor: 'initialization' stamp: 'HAW 10/Oct/2018, 12:52:35 pm (UTC)'!
initializeOf: aCompiledMethod are: aRawTypes

	method := aCompiledMethod.
	self initializeRawTypes: aRawTypes ! !

!ReturnTypeInfo class methodsFor: 'statistics' stamp: 'HAW 27/Mar/2019, 2:31:27 pm (UTC)'!
numberOfRawTypesForAll

	"
	self numberOfRawTypesForAll
	"

	| numberOfTypes |

	numberOfTypes := Bag new.
	[ ProtoObject withAllSubclassesDo: [ :aClass |
		aClass methodsDo: [ :aMethod | numberOfTypes add: (ReturnTypeInfo of: aMethod) typesSize ]]]
		on: MethodNotAnnotatingTypes
		do: [ :anError | anError resume: (AdditionalMethodState forMethod: anError method selector: anError method selector) ].

	^numberOfTypes contents! !

!ReturnTypeInfo class methodsFor: 'statistics' stamp: 'HAW 27/Mar/2019, 2:41:59 pm (UTC)'!
percentangeOfUsedRawTypes

	^VariablesTypes percentangeOfUsedRawTypesOf: self ! !

!ReturnTypeInfo class methodsFor: 'instance creation' stamp: 'HAW 28/Nov/2018, 5:35:23 pm (UTC)'!
of: aCompiledMethod

	^self of: aCompiledMethod are: aCompiledMethod returnRawTypes! !

!ReturnTypeInfo class methodsFor: 'instance creation' stamp: 'HAW 10/Oct/2018, 12:50:46 pm (UTC)'!
of: aCompiledMethod are: aRawTypes

	^self new initializeOf: aCompiledMethod are: aRawTypes ! !

!VariablesTypes methodsFor: 'collect info' stamp: 'HAW 23/Oct/2018, 3:21:44 pm (UTC)'!
addMegamorphicVariablesTo: allMegamorphicVariables

	self typesInfoDo: [ :aVarTypeInfo | aVarTypeInfo ifMegamorphicAddTo: allMegamorphicVariables ]
		! !

!VariablesTypes methodsFor: 'collect info' stamp: 'HAW 23/Oct/2018, 3:21:50 pm (UTC)'!
addTypesSizesTo: aBagCollector

	self typesInfoDo: [ :aVarTypeInfo | aBagCollector add: aVarTypeInfo typesSize ]! !

!VariablesTypes methodsFor: 'collect info' stamp: 'HAW 23/Oct/2018, 3:21:56 pm (UTC)'!
addWithNoCommonSupertypeTo: allWithNoCommonSupertype

	self typesInfoDo: [ :aVarTypeInfo | aVarTypeInfo addIfNoCommonSupertypeTo: allWithNoCommonSupertype ]! !

!VariablesTypes methodsFor: 'printing' stamp: 'HAW 23/Oct/2018, 5:17:36 pm (UTC)'!
printTypeInfo: typeInfo on: aStream

	aStream
		print: typeInfo;
		newLine! !

!VariablesTypes methodsFor: 'printing' stamp: 'HAW 23/Oct/2018, 5:18:04 pm (UTC)'!
printTypesInfoFooterOn: aStream

	aStream nextPut: $" ! !

!VariablesTypes methodsFor: 'printing' stamp: 'HAW 23/Oct/2018, 6:28:33 pm (UTC)'!
printTypesInfoHeaderOn: aStream

	self class printTypesInfoHeaderOn: aStream
	! !

!VariablesTypes methodsFor: 'printing' stamp: 'HAW 23/Oct/2018, 5:17:21 pm (UTC)'!
printTypesInfoOn: aStream

	self typesInfoDo: [ :typeInfo | self printTypeInfo: typeInfo on: aStream ].
	! !

!VariablesTypes methodsFor: 'printing' stamp: 'HAW 23/Oct/2018, 5:17:56 pm (UTC)'!
printVariablesTypesOn: aStream

	self typesInfoNotEmpty ifTrue: [
		self printTypesInfoHeaderOn: aStream.
		self printTypesInfoOn: aStream.
		self printTypesInfoFooterOn: aStream ]! !

!VariablesTypes methodsFor: 'types' stamp: 'HAW 22/Feb/2019, 10:16:51 pm (UTC)'!
localTypesInfoDo: aBlock

	self subclassResponsibility ! !

!VariablesTypes methodsFor: 'types' stamp: 'HAW 20/Oct/2018, 11:10:39 pm (UTC)'!
typeInfoOf: aVarName

	^self typeInfoOf: aVarName ifAbsent: [ self error: 'Invalid variable name' ].
	! !

!VariablesTypes methodsFor: 'types' stamp: 'HAW 16/Oct/2018, 1:57:59 am (UTC)'!
typeInfoOf: aVarName ifAbsent: anAbsentBlock

	self subclassResponsibility ! !

!VariablesTypes methodsFor: 'types' stamp: 'HAW 28/Feb/2019, 7:51:59 pm (UTC)'!
typesInfoDo: aBlock

	self subclassResponsibility ! !

!VariablesTypes methodsFor: 'types' stamp: 'HAW 23/Oct/2018, 3:34:19 pm (UTC)'!
typesInfoIsEmpty

	^self typesInfoSize = 0! !

!VariablesTypes methodsFor: 'types' stamp: 'HAW 23/Oct/2018, 3:34:00 pm (UTC)'!
typesInfoNotEmpty

	^self typesInfoIsEmpty not! !

!VariablesTypes methodsFor: 'types' stamp: 'HAW 28/Feb/2019, 7:52:56 pm (UTC)'!
typesInfoSize

	self subclassResponsibility ! !

!VariablesTypes methodsFor: 'types' stamp: 'HAW 21/Oct/2018, 3:26:50 am (UTC)'!
typesOf: aVarName

	^(self typeInfoOf: aVarName) types! !

!VariablesTypes methodsFor: 'types' stamp: 'HAW 21/Oct/2018, 5:14:31 am (UTC)'!
typesOf: aVarName ifAbsent: aBlock

	| varTypeInfo |

	varTypeInfo := self typeInfoOf: aVarName ifAbsent: [ ^aBlock value ].

	^varTypeInfo types! !

!VariablesTypes methodsFor: 'common selectors' stamp: 'HAW 16/Oct/2018, 1:37:35 am (UTC)'!
commonSelectorsOf: aVarName

	"
	SimpleMeasure instanceVariablesTypes commonSelectorsOf: 'unit'.
	SimpleMeasure instanceVariablesTypes commonSelectorsOf: 'amount'.
	"
	^ (self typeInfoOf: aVarName) commonSelectors ! !

!VariablesTypes methodsFor: 'common selectors' stamp: 'HAW 16/Oct/2018, 1:37:35 am (UTC)'!
commonSelectorsOf: aVarName previoustTo:  aSuperclass

	"
	SimpleMeasure instanceVariablesTypes commonSelectorsOf: 'unit' previousTo: Object
	SimpleMeasure instanceVariablesTypes commonSelectorsOf: 'amount' previousTo: Number
	"
	^ (self typeInfoOf: aVarName) commonSelectorsPreviousTo: aSuperclass ! !

!VariablesTypes methodsFor: 'common supertype' stamp: 'HAW 16/Oct/2018, 1:37:35 am (UTC)'!
commonSupertypeOf: aVarName

	"
	SimpleMeasure instanceVariablesTypes commonSupertypeOf: 'unit'.
	SimpleMeasure instanceVariablesTypes commonSupertypeOf: 'amount'.
	"
	^ (self typeInfoOf: aVarName) commonSupertype ! !

!VariablesTypes methodsFor: 'common supertype' stamp: 'HAW 16/Oct/2018, 1:37:35 am (UTC)'!
commonSupertypeOf: aVarName ifNoTypes: aBlock

	^ (self typeInfoOf: aVarName) commonSupertypeIfNoTypes: aBlock! !

!VariablesTypes methodsFor: 'variable names' stamp: 'NPM 10/Oct/2018, 11:21:52 pm (UTC)'!
variablesNames

	self subclassResponsibility.! !

!VariablesTypes class methodsFor: 'statistics' stamp: 'HAW 20/Oct/2018, 8:34:10 pm (UTC)'!
allMegamorphicVariables

	"
	InstanceVariablesTypes allMegamorphicVariables
	MethodVariablesTypes allMegamorphicVariables
	"

	| allMegamorphicVariables |

	allMegamorphicVariables := OrderedCollection new.
	ProtoObject withAllSubclassesDo: [ :aClass | self of: aClass do: [ :aVariablesTypes | aVariablesTypes addMegamorphicVariablesTo: allMegamorphicVariables ]].

	^allMegamorphicVariables ! !

!VariablesTypes class methodsFor: 'statistics' stamp: 'HAW 20/Oct/2018, 8:36:44 pm (UTC)'!
allWithNoCommonSupertype

	"
	InstanceVariablesTypes allWithNoCommonSupertype
	MethodVariablesTypes allWithNoCommonSupertype
	"

	| allWithNoCommonSupertype |

	allWithNoCommonSupertype := OrderedCollection new.
	ProtoObject withAllSubclassesDo: [ :aClass | self of: aClass do: [ :aVariablesTypes | aVariablesTypes addWithNoCommonSupertypeTo: allWithNoCommonSupertype ]].

	^allWithNoCommonSupertype

! !

!VariablesTypes class methodsFor: 'statistics' stamp: 'HAW 9/Mar/2021, 9:06:38 pm (UTC)'!
numberOfRawTypesForAll

	"
	InstanceVariablesTypes numberOfRawTypesForAll
	MethodVariablesTypes numberOfRawTypesForAll
	ReturnTypeInfo numberOfRawTypesForAll
	"

	self subclassResponsibility ! !

!VariablesTypes class methodsFor: 'statistics' stamp: 'HAW 20/Oct/2018, 8:45:10 pm (UTC)'!
numberOfTypesForAll

	"
	InstanceVariablesTypes numberOfTypesForAll
	MethodVariablesTypes numberOfTypesForAll
	"

	| numberOfTypes |

	numberOfTypes := Bag new.
	ProtoObject withAllSubclassesDo: [ :aClass | self of: aClass do: [ :aVariablesTypes |  aVariablesTypes addTypesSizesTo: numberOfTypes ]].

	^numberOfTypes contents! !

!VariablesTypes class methodsFor: 'statistics' stamp: 'HAW 27/Mar/2019, 2:42:17 pm (UTC)'!
percentangeOfUsedRawTypes

	"
	InstanceVariablesTypes percentangeOfUsedRawTypes.
	MethodVariablesTypes percentangeOfUsedRawTypes.
	ReturnTypeInfo percentangeOfUsedRawTypes
	"

	^self percentangeOfUsedRawTypesOf: self ! !

!VariablesTypes class methodsFor: 'statistics' stamp: 'HAW 27/Mar/2019, 2:40:37 pm (UTC)'!
percentangeOfUsedRawTypesOf: aVariableTypesClass

	| usedSlots numberOfRawTypesForAll |

	usedSlots := 0.
	numberOfRawTypesForAll := aVariableTypesClass numberOfRawTypesForAll.
	numberOfRawTypesForAll keysAndValuesDo: [ :size :time | usedSlots := usedSlots + (size*time) ].

	^(usedSlots/(numberOfRawTypesForAll sum * ClassDescription defaultRawTypesSize)) asFloat.! !

!VariablesTypes class methodsFor: 'types' stamp: 'HAW 23/Feb/2019, 2:04:39 am (UTC)'!
unload: aClassToUnload from: aRawTypes

	self subclassResponsibility ! !

!VariablesTypes class methodsFor: 'types' stamp: 'HAW 23/Feb/2019, 2:04:39 am (UTC)'!
unload: aClassToUnload fromAllRawTypesOf: aVariablesRawTypes

	aVariablesRawTypes ifNotNil: [
		aVariablesRawTypes do: [ :aRawTypes | self unload: aClassToUnload from: aRawTypes ]]
	! !

!VariablesTypes class methodsFor: 'printing' stamp: 'HAW 23/Oct/2018, 6:41:51 pm (UTC)'!
printTypesInfoHeaderOn: aStream

	self subclassResponsibility ! !

!VariablesTypes class methodsFor: 'printing' stamp: 'HAW 23/Oct/2018, 6:29:39 pm (UTC)'!
typesInfoHeader

	^String streamContents: [ :stream | self printTypesInfoHeaderOn: stream ]! !

!VariablesTypes class methodsFor: 'enumeration' stamp: 'HAW 20/Oct/2018, 8:34:16 pm (UTC)'!
of: aClass do: aBlock

	self subclassResponsibility ! !

!InstanceVariablesTypes methodsFor: 'initialization' stamp: 'HAW 9/Mar/2021, 7:40:49 pm (UTC)'!
initializeEachInstanceVariableRawTypes

	rawTypes ifNotNil: [
		class allInstVarNames withIndexDo: [ :instVarName :instVarIndex |
			rawTypes at: instVarIndex put: (class createInstanceVariableRawTypesFor: instVarName) ]]! !

!InstanceVariablesTypes methodsFor: 'initialization' stamp: 'HAW 16/Oct/2018, 9:43:18 am (UTC)'!
initializeOf: aClass rawTypes: aRawTypes

	class := aClass.
	rawTypes := aRawTypes.
	! !

!InstanceVariablesTypes methodsFor: 'initialization' stamp: 'HAW 17/Jan/2019, 3:49:21 pm (UTC)'!
storeAllInstancesCurrentTypes

	| instVarTypes |

	rawTypes isNil ifTrue: [ ^self ].

	instVarTypes := class allInstVarNames collect: [ :anInstVarName | self localTypeInfoOf: anInstVarName ].
	class allInstancesDo: [ :anInstance | self addTypeInformationOf: anInstance using: instVarTypes ]
	! !

!InstanceVariablesTypes methodsFor: 'collect info' stamp: 'HAW 17/Jan/2019, 3:49:21 pm (UTC)'!
addNumberOfRawTypesTo: aBagCollector

	rawTypes ifNotNil: [ class allInstVarNames do: [ :anInstVarName | aBagCollector add: (self localTypeInfoOf: anInstVarName) typesSize ]]! !

!InstanceVariablesTypes methodsFor: 'collect info' stamp: 'HAW 6/Nov/2018, 10:05:39 am (UTC)'!
addTypeInformationOf: anInstance using: instVarTypes

	instVarTypes do: [ :anInstVarTypeInfo | anInstVarTypeInfo addTypeFrom: anInstance ]
	! !

!InstanceVariablesTypes methodsFor: 'types' stamp: 'HAW 17/Jan/2019, 3:50:20 pm (UTC)'!
localTypeInfoOf: anInstVarName

	| instVarRawTypes |

	instVarRawTypes := self rawTypesOf: anInstVarName.

	^ class createLocalInstanceVariableTypeInfoOf: anInstVarName with: instVarRawTypes ! !

!InstanceVariablesTypes methodsFor: 'types' stamp: 'HAW 22/Feb/2019, 10:20:38 am (UTC)'!
localTypesInfoDo: aBlock

	self variablesNames do: [ :variableName | aBlock value: (self localTypeInfoOf: variableName) ]! !

!InstanceVariablesTypes methodsFor: 'types' stamp: 'HAW 20/Oct/2018, 7:39:45 pm (UTC)'!
rawTypesOf: anInstVarName

	| instVarIndex |

	instVarIndex := class indexOfInstanceVariable: anInstVarName ifAbsent: [ ^self error: anInstVarName, ' is not defined in ', class name, ' or its hierarchy' ].

	^(rawTypes isNil or: [ instVarIndex > rawTypes size ])
		ifTrue: [ nil ]
		ifFalse: [ rawTypes at: instVarIndex ].
	! !

!InstanceVariablesTypes methodsFor: 'types' stamp: 'HAW 17/Jan/2019, 4:00:35 pm (UTC)'!
typeInfoInHierarchyOf: anInstVarName

	| instVarRawTypes |

	instVarRawTypes := self rawTypesOf: anInstVarName.

	^ class createHierarchyInstanceVariableTypeInfoOf: anInstVarName with: instVarRawTypes ! !

!InstanceVariablesTypes methodsFor: 'types' stamp: 'HAW 10/Aug/2019, 2:38:08 pm (UTC)'!
typeInfoOf: anInstVarName ifAbsent: anAbsentBlock

	(class definesInstanceVariableNamedInHierarchy: anInstVarName) ifFalse:[ ^anAbsentBlock value ].

	^ self typeInfoInHierarchyOf: anInstVarName! !

!InstanceVariablesTypes methodsFor: 'types' stamp: 'HAW 28/Feb/2019, 7:51:49 pm (UTC)'!
typesInfoDo: aBlock

	self variablesNames do: [ :variableName | aBlock value: (self typeInfoOf: variableName) ]! !

!InstanceVariablesTypes methodsFor: 'types' stamp: 'HAW 28/Feb/2019, 7:52:46 pm (UTC)'!
typesInfoSize

	^self variablesNames size! !

!InstanceVariablesTypes methodsFor: 'variable names' stamp: 'HAW 20/Oct/2018, 8:00:06 pm (UTC)'!
variablesNames

	^class instVarNames ! !

!InstanceVariablesTypes methodsFor: 'testing' stamp: 'HAW 20/Oct/2018, 11:36:57 pm (UTC)'!
doesStoreTypes

	^rawTypes notNil ! !

!InstanceVariablesTypes methodsFor: 'megamorphic' stamp: 'HAW 16/Oct/2018, 1:37:35 am (UTC)'!
megamorphicInstanceVariables

	^ class allInstVarNames select: [ :anInstVarName | (self typeInfoOf: anInstVarName) isMegamorphic]! !

!InstanceVariablesTypes class methodsFor: 'instance creation' stamp: 'HAW 16/Oct/2018, 4:03:43 am (UTC)'!
of: aClass

	^self of: aClass rawTypes: aClass instanceVariablesRawTypes! !

!InstanceVariablesTypes class methodsFor: 'instance creation' stamp: 'HAW 5/Oct/2018, 12:09:31 am (UTC)'!
of: aClass rawTypes: rawTypes

	^self new initializeOf: aClass rawTypes: rawTypes! !

!InstanceVariablesTypes class methodsFor: 'types' stamp: 'HAW 23/Feb/2019, 2:04:39 am (UTC)'!
unload: aClassToUnload from: aRawTypes

	InstanceVariableTypeInfo unload: aClassToUnload from: aRawTypes ! !

!InstanceVariablesTypes class methodsFor: 'initialization' stamp: 'HAW 16/Oct/2018, 4:05:51 am (UTC)'!
initializeForAllClasses

	"
	self initializeForAllClasses.
	"

	ProtoObject withAllSubclassesDo: [ :aClass | aClass initializeInstanceVariablesRawTypes]! !

!InstanceVariablesTypes class methodsFor: 'initialization' stamp: 'HAW 16/Oct/2018, 4:06:09 am (UTC)'!
initializeForAllClassesWithAllInstances

	"
	self initializeForAllClassesWithAllInstances.
	"

	ProtoObject withAllSubclassesDo: [ :aClass | aClass initializeInstanceVariablesRawTypesWithAllInstances]! !

!InstanceVariablesTypes class methodsFor: 'enumeration' stamp: 'HAW 20/Oct/2018, 8:34:41 pm (UTC)'!
of: aClass do: aBlock

	aBlock value: aClass instanceVariablesTypes ! !

!InstanceVariablesTypes class methodsFor: 'printing' stamp: 'HAW 23/Oct/2018, 6:41:25 pm (UTC)'!
printTypesInfoHeaderOn: aStream

	aStream
		newLine;
		nextPut: $";
		newLine.
		! !

!InstanceVariablesTypes class methodsFor: 'statistics' stamp: 'HAW 20/Oct/2018, 8:48:53 pm (UTC)'!
numberOfRawTypesForAll

	"
	self numberOfRawTypesForAll
	"

	| numberOfTypes |

	numberOfTypes := Bag new.
	ProtoObject withAllSubclassesDo: [ :aClass | self of: aClass do: [ :aVariablesTypes | aVariablesTypes addNumberOfRawTypesTo: numberOfTypes ]].

	^numberOfTypes contents! !

!MethodVariablesTypes methodsFor: 'types' stamp: 'HAW 28/Feb/2019, 8:13:05 pm (UTC)'!
typeInfoOf: aVarName ifAbsent: anAbsentBlock

	| rawTypes |

	rawTypes := methodProperties rawTypesOf: aVarName ifAbsent: [ ^anAbsentBlock value ].

	^method methodClass createMethodVariableTypeInfoOf: aVarName in: method are: rawTypes ! !

!MethodVariablesTypes methodsFor: 'types' stamp: 'HAW 28/Feb/2019, 8:06:22 pm (UTC)'!
typesInfoDo: aBlock

	self variablesNamesDo: [ :aVarName | aBlock value: (self typeInfoOf: aVarName ifAbsent: [ self error: 'should not happen' ])]! !

!MethodVariablesTypes methodsFor: 'types' stamp: 'HAW 28/Feb/2019, 8:13:05 pm (UTC)'!
typesInfoSize

	methodProperties numberOfVariables! !

!MethodVariablesTypes methodsFor: 'variable names' stamp: 'HAW 28/Feb/2019, 8:13:05 pm (UTC)'!
variablesNames

	^methodProperties variablesNames! !

!MethodVariablesTypes methodsFor: 'variable names' stamp: 'HAW 28/Feb/2019, 8:13:05 pm (UTC)'!
variablesNamesDo: aBlock

	^ methodProperties variablesNamesDo: aBlock! !

!MethodVariablesTypes methodsFor: 'initialization' stamp: 'HAW 28/Feb/2019, 8:13:32 pm (UTC)'!
initializeOf: aCompiledMethod with: aMethodProperties

	method := aCompiledMethod.
	methodProperties := aMethodProperties
! !

!MethodVariablesTypes methodsFor: 'collect info' stamp: 'HAW 27/Mar/2019, 1:38:25 pm (UTC)'!
addNumberOfRawTypesTo: aBagCollector

	self typesInfoDo: [ :aTypeInfo |  aBagCollector add: aTypeInfo typesSize ]
	! !

!MethodVariablesTypes class methodsFor: 'instance creation' stamp: 'HAW 6/Mar/2019, 9:55:36 pm (UTC)'!
of: aCompiledMethod

	^self new initializeOf: aCompiledMethod with: aCompiledMethod typeAnnotationsHolder! !

!MethodVariablesTypes class methodsFor: 'types' stamp: 'HAW 23/Feb/2019, 2:04:39 am (UTC)'!
unload: aClassToUnload from: aRawTypes

	MethodVariableTypeInfo unload: aClassToUnload from: aRawTypes ! !

!MethodVariablesTypes class methodsFor: 'initialization' stamp: 'HAW 20/Oct/2018, 9:30:48 pm (UTC)'!
initializeForAllClasses

	"
	self initializeForAllClasses.
	"
	ProtoObject withAllSubclassesDo: [ :aClass | aClass initializeMethodsTypeInformation ]! !

!MethodVariablesTypes class methodsFor: 'enumeration' stamp: 'HAW 27/Aug/2019, 10:37:11 am (UTC)'!
of: aClass do: aBlock

	aClass methodsDo: [ :aCompiledMethod |
		[ aBlock value: aCompiledMethod methodVariablesTypes ]
			on: MethodNotAnnotatingTypes
			do: [ :error | ]]! !

!MethodVariablesTypes class methodsFor: 'statistics' stamp: 'HAW 27/Mar/2019, 2:15:33 pm (UTC)'!
numberOfRawTypesForAll

	"
	self numberOfRawTypesForAll
	"

	| numberOfTypes |

	numberOfTypes := Bag new.
	[ ProtoObject withAllSubclassesDo: [ :aClass |
		self of: aClass do: [ :aVariablesTypesOrNil | aVariablesTypesOrNil ifNotNil: [ aVariablesTypesOrNil addNumberOfRawTypesTo: numberOfTypes ]]]]
		on: MethodNotAnnotatingTypes
		do: [ :anError | anError resume: (AdditionalMethodState forMethod: anError method selector: anError method selector) ].

	^numberOfTypes contents! !

!MethodVariablesTypes class methodsFor: 'printing' stamp: 'HAW 23/Oct/2018, 6:43:23 pm (UTC)'!
printTypesInfoHeaderOn: aStream

	aStream
		newLine;
		nextPutAll: '"Type info:';
		newLine.
		! !

!TypeContextApplier methodsFor: 'updating / restoration' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
previous

	self subclassResponsibility! !

!TypeContextApplier methodsFor: 'updating / restoration' stamp: 'HAW 30/Dec/2026, 2:19:34 pm (UTC)'!
shouldUpdateFor: aMessageNode visiting: aBlockNode ifUpdated: anUpdatedBlock ifNotUpdated: aNotUpdatedBlock

	| context |

	context := self contextFor: aMessageNode visiting: aBlockNode.

	^context = self
		ifTrue: [ aNotUpdatedBlock value ]
		ifFalse: [ anUpdatedBlock value: context ]! !

!TypeContextApplier methodsFor: 'checking' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
shouldApplyTo: aParseNode

	self subclassResponsibility! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
buildContextForIfWithMessageNodeAsCondition: aMessageNode over: aBlockNode

	^self
		contextFor: aMessageNode receiverOrCascadeReceiver
		withBlockRejecting: (self is: aBlockNode asRejectingArgumentIn: aMessageNode)! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 30/Dec/2026, 6:18:11 pm (UTC)'!
buildContextForReceiverBeingNilIn: aMessageNode rejecting: aBlockIsRejecting

	^EqualsClassTypeContextApplier
		to: UndefinedObject
		on: aMessageNode receiverOrCascadeReceiver
		shouldFilterType: aBlockIsRejecting
		withPreviousContext: self! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 30/Dec/2026, 6:46:47 pm (UTC)'!
contextAfter: aStatement

	^aStatement typeContextAfterEvaluatingIn: self! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 30/Dec/2026, 5:56:21 pm (UTC)'!
contextAfterIf: aMessageNode

	| returningBlocks |

	returningBlocks := aMessageNode arguments select: [ :anArgument | anArgument isBlockThatAlwaysReturns ].
	returningBlocks size = 1 ifFalse: [ ^self ].

	^self
		contextFor: aMessageNode receiverOrCascadeReceiver
		withBlockRejecting: (self is: returningBlocks first asRejectingArgumentIn: aMessageNode) not! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 30/Dec/2026, 6:46:48 pm (UTC)'!
contextAfterMessage: aMessageNode

	"The statements that follow an if with a branch that returns are reached only through the other branch. The compiler rewrites ifNotNil: as an if, except in a cascade."

	(aMessageNode isIfNil and: [ aMessageNode arguments first isBlockThatAlwaysReturns ]) ifTrue: [
		^self buildContextForReceiverBeingNilIn: aMessageNode rejecting: true ].

	(aMessageNode isIfNotNil and: [ aMessageNode arguments first isBlockThatAlwaysReturns ]) ifTrue: [
		^self buildContextForReceiverBeingNilIn: aMessageNode rejecting: false ].

	aMessageNode isIfWithMessageNodeAsCondition ifTrue: [ ^self contextAfterIf: aMessageNode ].

	^self! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 30/Dec/2026, 9:14:07 pm (UTC)'!
contextFor: aMessageNode visiting: anArgument

	"An argument that is not a block is evaluated before the message is sent, so no context reaches it. The compiler rewrites ifNotNil: as an if, except in a cascade or when its argument is not a block."

	anArgument isBlockNode ifFalse: [ ^self ].

	aMessageNode isIfWithMessageNodeAsCondition ifTrue: [
		^self buildContextForIfWithMessageNodeAsCondition: aMessageNode over: anArgument ].

	aMessageNode isIfNil ifTrue: [ ^self buildContextForReceiverBeingNilIn: aMessageNode rejecting: false ].

	aMessageNode isIfNotNil ifTrue: [ ^self buildContextForReceiverBeingNilIn: aMessageNode rejecting: true ].

	aMessageNode isLogicalOperator ifTrue: [
		^self contextInside: anArgument ofLogicalOperator: aMessageNode ].

	^self! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 29/Dec/2026, 9:53:50 pm (UTC)'!
contextFor: aCondition whenComparingClassNameWithObjectClassNameWithBlockRejecting: aBlockIsRejecting

	| typeToApplyOnCast objectToCast |

	aCondition isObjectClassNameComparedToClassName
		ifTrue: [
			typeToApplyOnCast := aCondition arguments first receiver key value.
			objectToCast := aCondition receiver receiver receiver ]
		ifFalse: [
			typeToApplyOnCast := aCondition receiver receiver key value.
			objectToCast := aCondition arguments first receiver receiver ].

	^EqualsClassTypeContextApplier
		to: typeToApplyOnCast
		on: objectToCast
		shouldFilterType: (self shouldFilterTypeFor: aCondition knowing: aBlockIsRejecting)
		withPreviousContext: self! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 29/Dec/2026, 9:54:29 pm (UTC)'!
contextFor: aCondition whenComparingClassSymbolWithObjectClassNameWithBlockRejecting: aBlockIsRejecting

	| typeToApplyOnCast objectToCast |

	aCondition isObjectClassNameComparedToClassSymbol
		ifTrue: [
			typeToApplyOnCast := Smalltalk classNamed: aCondition arguments first key.
			objectToCast := aCondition receiver receiver receiver ]
		ifFalse: [
			typeToApplyOnCast := Smalltalk classNamed: aCondition receiver key.
			objectToCast := aCondition arguments first receiver receiver ].

	^EqualsClassTypeContextApplier
		to: typeToApplyOnCast
		on: objectToCast
		shouldFilterType: (self shouldFilterTypeFor: aCondition knowing: aBlockIsRejecting)
		withPreviousContext: self! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
contextFor: aCondition whenComparingClassWithObjectClassWithBlockRejecting: aBlockIsRejecting

	| typeToApplyOnCast objectToCast |

	aCondition isObjectClassComparedToClass
		ifTrue: [
			typeToApplyOnCast := aCondition arguments first key value.
			objectToCast := aCondition receiver receiver ]
		ifFalse: [
			typeToApplyOnCast := aCondition receiver key value.
			objectToCast := aCondition arguments first receiver ].

	^EqualsClassTypeContextApplier
		to: typeToApplyOnCast
		on: objectToCast
		shouldFilterType: (self shouldFilterTypeFor: aCondition knowing: aBlockIsRejecting)
		withPreviousContext: self! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
contextFor: aCondition whenComparingLiteralWithObjectWithBlockRejecting: aBlockIsRejecting

	| typeToApplyOnCast objectToCast |

	aCondition isObjectComparedToLiteral
		ifTrue: [
			typeToApplyOnCast := aCondition arguments first literalValue class.
			objectToCast := aCondition receiver ]
		ifFalse: [
			typeToApplyOnCast := aCondition receiver literalValue class.
			objectToCast := aCondition arguments first ].

	^EqualsToLiteralContextApplier
		to: typeToApplyOnCast
		on: objectToCast
		shouldFilterType: (self shouldFilterTypeFor: aCondition knowing: aBlockIsRejecting)
		withPreviousContext: self! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 30/Dec/2026, 2:18:49 pm (UTC)'!
contextFor: aCondition whenComparingObjectToNilWithBlockRejecting: aBlockIsRejecting

	| objectToCast |

	objectToCast := (aCondition isNotNil or: [ aCondition isFirstArgumentNil ])
		ifTrue: [ aCondition receiver ]
		ifFalse: [ aCondition arguments first ].

	^EqualsClassTypeContextApplier
		to: UndefinedObject
		on: objectToCast
		shouldFilterType: (self shouldFilterTypeFor: aCondition knowing: aBlockIsRejecting)
		withPreviousContext: self! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 30/Dec/2026, 3:58:30 pm (UTC)'!
contextFor: aCondition whenLogicalOperatorWithBlockRejecting: aBlockIsRejecting

	| contextAppliers |

	contextAppliers := aCondition logicalOperands collect: [ :anOperand |
		self contextFor: anOperand withBlockRejecting: aBlockIsRejecting ].

	^(self logicalContextApplierClassFor: aCondition withBlockRejecting: aBlockIsRejecting)
		withAll: contextAppliers
		withPreviousContext: self! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
contextFor: aCondition whenSendingIsTypeMessageWithBlockRejecting: aBlockIsRejecting

	^IsTypeMessageContextApplier
		with: aCondition selectorSymbol
		on: aCondition receiver
		isRejecting: aBlockIsRejecting
		withPreviousContext: self! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 30/Dec/2026, 9:34:48 pm (UTC)'!
contextFor: aCondition withBlockRejecting: aBlockIsRejecting

	aCondition isMessageNode ifFalse: [ ^self ].

	aCondition isNegated ifTrue: [
		^self contextFor: aCondition receiver withBlockRejecting: aBlockIsRejecting not ].

	(aCondition isDisjunction or: [ aCondition isConjunction ]) ifTrue: [
		^self contextFor: aCondition whenLogicalOperatorWithBlockRejecting: aBlockIsRejecting ].

	aCondition isComparingEqualityForClassWithObjectClass ifTrue: [
		^self
			contextFor: aCondition
			whenComparingClassWithObjectClassWithBlockRejecting: aBlockIsRejecting ].

	aCondition isComparingEqualityForClassNameWithObjectClassName ifTrue: [
		^self
			contextFor: aCondition
			whenComparingClassNameWithObjectClassNameWithBlockRejecting: aBlockIsRejecting ].

	aCondition isComparingEqualityForClassSymbolWithObjectClassName ifTrue: [
		^self
			contextFor: aCondition
			whenComparingClassSymbolWithObjectClassNameWithBlockRejecting: aBlockIsRejecting ].

	aCondition isComparingEqualityForLiteralWithObject ifTrue: [
		^self
			contextFor: aCondition
			whenComparingLiteralWithObjectWithBlockRejecting: aBlockIsRejecting ].

	aCondition isIsKindOfWithLiteralBehavior ifTrue: [
		^IsKindOfTypeContextApplier
			to: aCondition arguments first key value
			on: aCondition receiver
			shouldFilterType: aBlockIsRejecting
			withPreviousContext: self ].

	aCondition isComparingToNil ifTrue: [
		^self contextFor: aCondition whenComparingObjectToNilWithBlockRejecting: aBlockIsRejecting ].

	aCondition isUnaryMessageSend ifTrue: [
		^self contextFor: aCondition whenSendingIsTypeMessageWithBlockRejecting: aBlockIsRejecting ].

	^self! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 30/Dec/2026, 6:12:34 pm (UTC)'!
contextInside: aBlockNode ofLogicalOperator: aMessageNode

	"A block of and: is evaluated when the conditions before it hold, and one of or: when none of them does."

	| contextAppliers |

	contextAppliers := (aMessageNode logicalOperandsBefore: aBlockNode) collect: [ :anOperand |
		self contextFor: anOperand withBlockRejecting: aMessageNode isDisjunction ].

	^contextAppliers
		ifEmpty: [ self ]
		ifNotEmpty: [ ConjunctionContextApplier withAll: contextAppliers withPreviousContext: self ]! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
falseArgumentInIfFalseMessageFrom: aMessageNode

	"The compiler gives #ifFalse: two arguments, the first one empty, when its block is written in place, and only one when the block comes in a variable."

	^aMessageNode arguments last! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
is: aBlockNode asRejectingArgumentIn: aMessageNode

	^(aMessageNode selectorSymbol = #ifFalse: and: [ aBlockNode = (self falseArgumentInIfFalseMessageFrom: aMessageNode) ])
		or: [ aMessageNode selectorSymbol = #ifTrue:ifFalse: and: [ aBlockNode = aMessageNode arguments second ] ]! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 30/Dec/2026, 3:59:46 pm (UTC)'!
logicalContextApplierClassFor: aCondition withBlockRejecting: aBlockIsRejecting

	"Rejecting a conjunction is reached when any of its conditions is rejected, and rejecting a disjunction when all of them are."

	^(aCondition isConjunction xor: aBlockIsRejecting)
		ifTrue: [ ConjunctionContextApplier ]
		ifFalse: [ DisjunctionContextApplier ]! !

!TypeContextApplier methodsFor: 'contexts building' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
shouldFilterTypeFor: aCondition knowing: aBlockIsRejecting

	^aBlockIsRejecting eqv: aCondition isEqualOrIdentical! !

!TypeContextApplier methodsFor: 'live type' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
liveTypeFor: aParseNode in: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons

	self subclassResponsibility! !

!CastingRejectingContextApplier methodsFor: 'checking' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
previous

	^previousContext! !

!CastingRejectingContextApplier methodsFor: 'checking' stamp: 'HAW 30/Dec/2026, 6:16:42 pm (UTC)'!
shouldApplyTo: aParseNode

	^aParseNode isVariableNode and: [ objectToApply evaluatesToSameObjectAs: aParseNode ]! !

!CastingRejectingContextApplier methodsFor: 'checking' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
shouldFilter

	^shouldFilter! !

!CastingRejectingContextApplier methodsFor: 'live type' stamp: 'HAW 30/Dec/2026, 6:16:42 pm (UTC)'!
liveTypeFor: aParseNode in: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons

	(self shouldApplyTo: aParseNode) ifFalse: [
		^self
			previousLiveTypeFor: aParseNode
			in: aCompiledMethod
			addingIncompleteTypeInfoTo: aCollectionOfReasons ].

	^self shouldFilter
		ifTrue: [
			self
				liveTypeRejectingObjectFor: aParseNode
				in: aCompiledMethod
				addingIncompleteTypeInfoTo: aCollectionOfReasons ]
		ifFalse: [
			self
				liveTypeCastingObjectFor: aParseNode
				in: aCompiledMethod
				addingIncompleteTypeInfoTo: aCollectionOfReasons ]! !

!CastingRejectingContextApplier methodsFor: 'live type - private' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
liveTypeCastingObjectFor: aParseNode in: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons

	self subclassResponsibility! !

!CastingRejectingContextApplier methodsFor: 'live type - private' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
liveTypeRejectingObjectFor: aParseNode in: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons

	self subclassResponsibility! !

!CastingRejectingContextApplier methodsFor: 'live type - private' stamp: 'HAW 30/Dec/2026, 12:41:24 pm (UTC)'!
previousLiveTypeFor: aParseNode in: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons

	^previousContext
		liveTypeFor: aParseNode
		in: aCompiledMethod
		addingIncompleteTypeInfoTo: aCollectionOfReasons! !

!EqualsClassTypeContextApplier methodsFor: 'live type - private' stamp: 'HAW 30/Dec/2026, 3:17:52 pm (UTC)'!
liveTypeCastingObjectFor: aParseNode in: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons

	^LiveType for: { type }! !

!EqualsClassTypeContextApplier methodsFor: 'live type - private' stamp: 'HAW 30/Dec/2026, 3:17:52 pm (UTC)'!
liveTypeRejectingObjectFor: aParseNode in: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons

	| originalLiveType |

	originalLiveType := self
		previousLiveTypeFor: aParseNode
		in: aCompiledMethod
		addingIncompleteTypeInfoTo: aCollectionOfReasons.

	^LiveType for: (originalLiveType classes copyWithout: type)! !

!EqualsClassTypeContextApplier methodsFor: 'initialization' stamp: 'HAW 30/Dec/2026, 12:41:24 pm (UTC)'!
initializeToApply: aType on: anObjectToApply shouldFilterType: aTypeShouldBeFiltered withPreviousContext: aContextApplier

	type := aType.
	objectToApply := anObjectToApply.
	shouldFilter := aTypeShouldBeFiltered.
	previousContext := aContextApplier! !

!EqualsClassTypeContextApplier class methodsFor: 'instance creation' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
to: aType on: anObjectToCast shouldFilterType: aTypeShouldBeFiltered withPreviousContext: aContextApplier

	^self new
		initializeToApply: aType
		on: anObjectToCast
		shouldFilterType: aTypeShouldBeFiltered
		withPreviousContext: aContextApplier! !

!IsKindOfTypeContextApplier methodsFor: 'initialization' stamp: 'HAW 30/Dec/2026, 12:42:17 pm (UTC)'!
initializeToApply: aType on: anObjectToApply shouldFilterType: aTypeShouldBeFiltered withPreviousContext: aContextApplier

	type := aType.
	objectToApply := anObjectToApply.
	shouldFilter := aTypeShouldBeFiltered.
	previousContext := aContextApplier! !

!IsKindOfTypeContextApplier methodsFor: 'live type - private' stamp: 'HAW 30/Dec/2026, 3:17:52 pm (UTC)'!
liveTypeCastingObjectFor: aParseNode in: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons

	| originalLiveType |

	originalLiveType := self
		previousLiveTypeFor: aParseNode
		in: aCompiledMethod
		addingIncompleteTypeInfoTo: aCollectionOfReasons.

	^LiveType for: (originalLiveType classes select: [ :aClass | aClass includesBehavior: type ])! !

!IsKindOfTypeContextApplier methodsFor: 'live type - private' stamp: 'HAW 30/Dec/2026, 3:17:52 pm (UTC)'!
liveTypeRejectingObjectFor: aParseNode in: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons

	| originalLiveType |

	originalLiveType := self
		previousLiveTypeFor: aParseNode
		in: aCompiledMethod
		addingIncompleteTypeInfoTo: aCollectionOfReasons.

	^LiveType for: (originalLiveType classes reject: [ :aClass | aClass includesBehavior: type ])! !

!IsKindOfTypeContextApplier class methodsFor: 'instance creation' stamp: 'HAW 30/Dec/2026, 12:42:17 pm (UTC)'!
to: aType on: anObjectToCast shouldFilterType: aTypeShouldBeFiltered withPreviousContext: aContextApplier

	^self new
		initializeToApply: aType
		on: anObjectToCast
		shouldFilterType: aTypeShouldBeFiltered
		withPreviousContext: aContextApplier! !

!IsTypeMessageContextApplier methodsFor: 'initialization' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
initializeWith: aMessageSelector on: anObjectToCast isRejecting: aTypeShouldBeFiltered withPreviousContext: aContextApplier

	messageSelector := aMessageSelector.
	objectToApply := anObjectToCast.
	shouldFilter := aTypeShouldBeFiltered.
	previousContext := aContextApplier! !

!IsTypeMessageContextApplier methodsFor: 'live type - private' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
canBeAnsweredFalseBy: aClass

	^(aClass canUnderstand: messageSelector)
		and: [ (aClass lookupSelector: messageSelector) isReturnSpecialTrue not ]! !

!IsTypeMessageContextApplier methodsFor: 'live type - private' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
canBeAnsweredTrueBy: aClass

	^(aClass canUnderstand: messageSelector)
		and: [ (aClass lookupSelector: messageSelector) isReturnSpecialFalse not ]! !

!IsTypeMessageContextApplier methodsFor: 'live type - private' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
implementorsReturningTrue

	^((Smalltalk allImplementorsOf: messageSelector)
		select: [ :aMethodReference | aMethodReference compiledMethod isReturnSpecialTrue ])
		collect: [ :aMethodReference | aMethodReference actualClass ]! !

!IsTypeMessageContextApplier methodsFor: 'live type - private' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
liveTypeCastingObjectFor: aParseNode in: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons

	| originalLiveType castedClasses |

	originalLiveType := self
		previousLiveTypeFor: aParseNode
		in: aCompiledMethod
		addingIncompleteTypeInfoTo: aCollectionOfReasons.
	castedClasses := originalLiveType classes select: [ :aClass | self canBeAnsweredTrueBy: aClass ].

	^LiveType for: (castedClasses ifEmpty: [ self implementorsReturningTrue ])! !

!IsTypeMessageContextApplier methodsFor: 'live type - private' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
liveTypeRejectingObjectFor: aParseNode in: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons

	| originalLiveType |

	originalLiveType := self
		previousLiveTypeFor: aParseNode
		in: aCompiledMethod
		addingIncompleteTypeInfoTo: aCollectionOfReasons.

	^LiveType for: (originalLiveType classes select: [ :aClass | self canBeAnsweredFalseBy: aClass ])! !

!IsTypeMessageContextApplier class methodsFor: 'instance creation' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
with: aMessageSelector on: anObjectToCast isRejecting: aTypeShouldBeFiltered withPreviousContext: aContextApplier

	^self new
		initializeWith: aMessageSelector
		on: anObjectToCast
		isRejecting: aTypeShouldBeFiltered
		withPreviousContext: aContextApplier! !

!EqualsToLiteralContextApplier methodsFor: 'initialization' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
initializeToApply: aType on: anObjectToApply shouldFilterType: aTypeShouldBeFiltered withPreviousContext: aContextApplier

	type := aType.
	objectToApply := anObjectToApply.
	shouldFilter := aTypeShouldBeFiltered.
	previousContext := aContextApplier! !

!EqualsToLiteralContextApplier methodsFor: 'live type' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
liveTypeFor: aParseNode in: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons

	^((self shouldApplyTo: aParseNode) and: [ self isEquals ])
		ifTrue: [ LiveType for: { type } ]
		ifFalse: [
			previousContext
				liveTypeFor: aParseNode
				in: aCompiledMethod
				addingIncompleteTypeInfoTo: aCollectionOfReasons ]! !

!EqualsToLiteralContextApplier methodsFor: 'checking' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
isEquals

	^self shouldFilter not! !

!EqualsToLiteralContextApplier methodsFor: 'checking' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
previous

	^previousContext! !

!EqualsToLiteralContextApplier methodsFor: 'checking' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
shouldApplyTo: aParseNode

	^aParseNode isVariableNode and: [ objectToApply = aParseNode ]! !

!EqualsToLiteralContextApplier methodsFor: 'checking' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
shouldFilter

	^shouldFilter! !

!EqualsToLiteralContextApplier class methodsFor: 'instance creation' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
to: aType on: anObjectToCast shouldFilterType: aTypeShouldBeFiltered withPreviousContext: aContextApplier

	^self new
		initializeToApply: aType
		on: anObjectToCast
		shouldFilterType: aTypeShouldBeFiltered
		withPreviousContext: aContextApplier! !

!GeneralContextApplier methodsFor: 'restoration' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
previous

	"There is no context more general than this one, so there is nothing to go back to."

	^self! !

!GeneralContextApplier methodsFor: 'live type' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
liveTypeFor: aParseNode in: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons

	^aParseNode liveTypeIn: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons! !

!LogicalContextApplier methodsFor: 'initialization' stamp: 'HAW 30/Dec/2026, 3:57:57 pm (UTC)'!
initializeWithAll: aCollectionOfContextAppliers withPreviousContext: aContextApplier

	contextAppliers := aCollectionOfContextAppliers.
	previousContext := aContextApplier! !

!LogicalContextApplier methodsFor: 'updating / restoration' stamp: 'HAW 30/Dec/2026, 3:57:57 pm (UTC)'!
previous

	^previousContext! !

!LogicalContextApplier methodsFor: 'live type' stamp: 'HAW 30/Dec/2026, 3:57:57 pm (UTC)'!
liveTypeFor: aParseNode in: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons

	| liveTypes |

	liveTypes := contextAppliers collect: [ :aContextApplier |
		aContextApplier
			liveTypeFor: aParseNode
			in: aCompiledMethod
			addingIncompleteTypeInfoTo: aCollectionOfReasons ].

	^LiveType for: (self classesCombining: liveTypes)! !

!LogicalContextApplier methodsFor: 'live type - private' stamp: 'HAW 30/Dec/2026, 3:57:57 pm (UTC)'!
classesCombining: aCollectionOfLiveTypes

	self subclassResponsibility! !

!LogicalContextApplier class methodsFor: 'instance creation' stamp: 'HAW 30/Dec/2026, 3:57:57 pm (UTC)'!
withAll: aCollectionOfContextAppliers withPreviousContext: aContextApplier

	^self new initializeWithAll: aCollectionOfContextAppliers withPreviousContext: aContextApplier! !

!ConjunctionContextApplier methodsFor: 'live type - private' stamp: 'HAW 30/Dec/2026, 3:57:57 pm (UTC)'!
classesCombining: aCollectionOfLiveTypes

	^aCollectionOfLiveTypes allButFirst
		inject: aCollectionOfLiveTypes first classes
		into: [ :classes :aLiveType | classes intersection: aLiveType classes ]! !

!DisjunctionContextApplier methodsFor: 'live type - private' stamp: 'HAW 30/Dec/2026, 3:57:57 pm (UTC)'!
classesCombining: aCollectionOfLiveTypes

	^(aCollectionOfLiveTypes
		inject: #()
		into: [ :classes :aLiveType | classes, aLiveType classes ]) withoutDuplicates! !

!ContextAppliersTestTopClass methodsFor: 'testing' stamp: 'HAW 30/Dec/2026, 9:34:48 pm (UTC)'!
hasSomeFeature

	^true! !

!ContextAppliersTestTopClass methodsFor: 'testing' stamp: 'HAW 30/Dec/2026, 2:15:38 pm (UTC)'!
isSomeTypeMessage

	^true! !

!ContextAppliersTestTopClass methodsFor: 'messages' stamp: 'HAW 30/Dec/2026, 2:15:38 pm (UTC)'!
someMessage

	^'hi'! !

!ContextAppliersTestMiddleClassA methodsFor: 'testing' stamp: 'HAW 30/Dec/2026, 9:34:48 pm (UTC)'!
hasSomeFeature

	^false! !

!ContextAppliersTestMiddleClassA methodsFor: 'testing' stamp: 'HAW 30/Dec/2026, 2:15:38 pm (UTC)'!
isSomeTypeMessage

	^false! !

!ContextAppliersTestMiddleClassA methodsFor: 'messages' stamp: 'HAW 30/Dec/2026, 2:15:38 pm (UTC)'!
anotherMessage

	^'bye'! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 10:08:53 pm (UTC)'!
typeCastClassNameDistinctObjectClassName

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	SmallInteger name ~= v1 class name ifFalse: [ v1 factorial ] ifTrue: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 10:08:53 pm (UTC)'!
typeCastClassNameEqualsObjectClassName

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	SmallInteger name = v1 class name ifTrue: [ v1 factorial ] ifFalse: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 10:08:53 pm (UTC)'!
typeCastClassSymbolEqualsObjectClassName

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	#SmallInteger = v1 class name ifTrue: [ v1 factorial ] ifFalse: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:50:59 pm (UTC)'!
typeCastDistinctIfTrue

	| v1 |

	v1 := 5.
	v1 := OrderedCollection new.
	v1 := 'true'.

	v1 class ~~ SmallInteger ifTrue: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:50:59 pm (UTC)'!
typeCastDistinctLiteralFirstThenObject

	instance1 := OrderedCollection new.
	instance1 := 'test'.

	String ~= instance1 class ifTrue: [ instance1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:51:50 pm (UTC)'!
typeCastDistinctNegatedIfTrue

	| v1 |

	v1 := 5.
	v1 := OrderedCollection new.
	v1 := 'true'.

	(v1 class ~~ SmallInteger) not ifTrue: [ v1 factorial ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:51:50 pm (UTC)'!
typeCastDistinctNegatedLiteralFirstThenObject

	instance1 := OrderedCollection new.
	instance1 := 'true'.

	(String ~= instance1 class) not ifTrue: [ instance1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
typeCastForParseNodeClass

	| v1 |

	v1 := Date today.
	v1 := 5.

	v1 class = SmallInteger ifFalse: [ v1 class ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 10:06:03 pm (UTC)'!
typeCastForParseNodeClassIfTrue

	| v1 |

	v1 := Date today.
	v1 := 5.

	v1 class = SmallInteger ifTrue: [ v1 class ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
typeCastIfFalse

	| v1 |

	v1 := 5.
	v1 := OrderedCollection new.
	v1 := 'true'.

	v1 class = SmallInteger ifFalse: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
typeCastIfFalseIfTrue

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	v1 class = SmallInteger ifFalse: [ v1 isEmpty ] ifTrue: [ v1 factorial ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
typeCastIfFalseNested

	| v1 |

	v1 := OrderedCollection new.
	v1 := Date today.
	v1 := 5.
	v1 := true.

	v1 class = SmallInteger ifFalse: [
		v1 class = OrderedCollection ifFalse: [
			v1 class = Date ifFalse: [ v1 not ] ] ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
typeCastIfFalseWithBlockVariable

	| v1 block |

	v1 := 5.
	v1 := OrderedCollection new.
	v1 := 'true'.
	block := [ v1 isEmpty ].

	v1 class = SmallInteger ifFalse: block! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
typeCastIfTrue

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.

	v1 class = SmallInteger ifTrue: [ v1 factorial ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 30/Dec/2026, 8:40:53 pm (UTC)'!
typeCastIfTrueIfFalse

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	v1 class = SmallInteger ifTrue: [ v1 factorial ] ifFalse: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
typeCastIfTrueIfFalseManyVariables

	| v1 v2 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.
	v2 := 5.
	v2 := Date today.

	v1 class = SmallInteger ifTrue: [ v2 month ] ifFalse: [ v2 year ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
typeCastIfTrueIfFalseNestedManyVariables

	| v1 v2 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.
	v2 := 5.
	v2 := Date today.

	v1 class = SmallInteger ifTrue: [
		v2 class = SmallInteger ifFalse: [
			v2 month.
			v1 asFloat ] ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
typeCastLiteralFirstThenObject

	instance1 := OrderedCollection new.
	instance1 := 'true'.

	String = instance1 class ifTrue: [ instance1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:51:50 pm (UTC)'!
typeCastManyNegations

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	(v1 class == SmallInteger) not not not ifTrue: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 10:08:08 pm (UTC)'!
typeCastNameOfAnObjectEqualsObjectClassName

	| v1 v2 |

	v1 := 'true'.
	v1 := 5.
	v2 := 5.

	v2 name = v1 class name ifTrue: [ v1 isEmpty ] ifFalse: [ v1 factorial ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:50:59 pm (UTC)'!
typeCastNegatedIfFalse

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	(v1 class == SmallInteger) not ifFalse: [ v1 factorial ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:51:50 pm (UTC)'!
typeCastNegatedLiteralFirstThenObject

	instance1 := OrderedCollection new.
	instance1 := 'true'.

	(String = instance1 class) not ifTrue: [ instance1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 10:08:53 pm (UTC)'!
typeCastObjectClassNameDistinctClassSymbol

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	v1 class name ~~ #SmallInteger ifFalse: [ v1 factorial ] ifTrue: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:53:19 pm (UTC)'!
typeCastObjectClassNameEqualsClassName

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	v1 class name = SmallInteger name ifTrue: [ v1 factorial ] ifFalse: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:54:29 pm (UTC)'!
typeCastObjectClassNameEqualsClassSymbol

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	v1 class name = #SmallInteger ifTrue: [ v1 factorial ] ifFalse: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 10:08:08 pm (UTC)'!
typeCastObjectClassNameEqualsNameOfAnObject

	| v1 v2 |

	v1 := 'true'.
	v1 := 5.
	v2 := 5.

	v1 class name = v2 name ifTrue: [ v1 isEmpty ] ifFalse: [ v1 factorial ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals type context' stamp: 'HAW 29/Dec/2026, 9:54:29 pm (UTC)'!
typeCastObjectClassNameEqualsNonexistentClassSymbol

	| v1 |

	v1 := 5.
	v1 := OrderedCollection new.
	v1 := 'true'.

	v1 class name = #DONTCREATETHISCLASSPLEASE ifTrue: [ v1 factorial ] ifFalse: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'general' stamp: 'HAW 30/Dec/2026, 12:41:24 pm (UTC)'!
branchWithNoEffectOverVariables

	| v1 |

	v1 := Date today.
	v1 := 14.

	v1 > 1 ifTrue: [ v1 factorial ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'general' stamp: 'HAW 29/Dec/2026, 10:07:11 pm (UTC)'!
branchWithNoEffectOverVariablesInsideATypeCast

	| v1 |

	v1 := 'true'.
	v1 := 5.

	v1 class = SmallInteger ifTrue: [
		v1 > 3 ifTrue: [ v1 factorial ].
		v1 even ifTrue: [ v1 sqrt ] ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'general' stamp: 'HAW 29/Dec/2026, 10:09:54 pm (UTC)'!
someMessage! !

!TypesWithContextAppliersTestMethods methodsFor: 'general' stamp: 'HAW 29/Dec/2026, 10:09:54 pm (UTC)'!
someMessageWithArgument: anArgument! !

!TypesWithContextAppliersTestMethods methodsFor: 'general' stamp: 'HAW 29/Dec/2026, 10:09:54 pm (UTC)'!
typeCastWithBranchAsMessageArgument

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	self someMessageWithArgument: (v1 class = SmallInteger ifTrue: [ v1 factorial ])! !

!TypesWithContextAppliersTestMethods methodsFor: 'general' stamp: 'HAW 29/Dec/2026, 10:09:54 pm (UTC)'!
typeCastWithBranchAsMessageReceiver

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	(v1 class = SmallInteger
		ifTrue: [
			v1 factorial.
			self ]
		ifFalse: [ self ]) someMessage! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to literal context' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
typeCastDistinctToLiteral

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	v1 ~= 5 ifTrue: [ v1 + 5 ] ifFalse: [ v1 + 10 ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to literal context' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
typeCastEqualsToLiteralIfFalse

	| v1 |

	v1 := 6.
	v1 := OrderedCollection new.
	v1 := 'true'.

	v1 = 5 ifFalse: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to literal context' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
typeCastEqualsToLiteralIfTrue

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	v1 = 5 ifTrue: [ v1 + 10 ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to literal context' stamp: 'HAW 30/Dec/2026, 12:41:24 pm (UTC)'!
typeCastLiteralDistinctToObject

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	5 ~~ v1 ifTrue: [ v1 + 5 ] ifFalse: [ v1 + 10 ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to literal context' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
typeCastLiteralEqualsToObjectIfTrue

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	5 == v1 ifTrue: [ v1 + 10 ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'is kind of context' stamp: 'HAW 30/Dec/2026, 12:42:17 pm (UTC)'!
isKindOfCastForChildType

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.

	(v1 isKindOf: String) ifTrue: [ v1 first ] ifFalse: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'is kind of context' stamp: 'HAW 30/Dec/2026, 12:42:17 pm (UTC)'!
isKindOfCastForParseNodeClass

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.

	(v1 isKindOf: String) ifTrue: [ v1 class ] ifFalse: [ v1 class name ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'is kind of context' stamp: 'HAW 30/Dec/2026, 12:43:12 pm (UTC)'!
isKindOfCastForSupertype

	| v1 |

	v1 := OrderedCollection new.
	v1 := Array new.

	(v1 isKindOf: SequenceableCollection) ifTrue: [ v1 isSequenceable ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'is kind of context' stamp: 'HAW 30/Dec/2026, 12:43:12 pm (UTC)'!
isKindOfRejectForSupertype

	| v1 |

	v1 := OrderedCollection new.
	v1 := Array new.
	v1 := 5.

	(v1 isKindOf: SequenceableCollection) ifFalse: [ v1 factorial ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
isIsMessageCast

	| v1 |

	v1 := Array new.
	v1 := OrderedCollection new.

	v1 isInteger ifTrue: [ v1 factorial ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 3:17:12 pm (UTC)'!
isIsMessageCastForParseNodeClass

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'test'.

	v1 isString ifTrue: [ v1 class ] ifFalse: [ v1 class name ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
isIsMessageCastWithSubclasses

	| v1 |

	v1 := Array new.
	v1 := 5.
	v1 := OrderedCollection new.

	v1 isCollection ifTrue: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
isIsMessageDifferentTypes

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'test'.

	v1 isInteger ifTrue: [ v1 factorial ] ifFalse: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
isIsMessageNotAnsweredWithALiteralBoolean

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'test'.

	v1 isEmpty ifTrue: [ v1 size ] ifFalse: [ v1 first ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
isIsMessageNotUnderstoodByAType

	| v1 |

	v1 := 5.
	v1 := 'test'.

	v1 isEmpty ifTrue: [ v1 size ] ifFalse: [ v1 first ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
isIsMessageOnADifferentVariable

	| v1 |

	instance1 := OrderedCollection new.
	instance1 := 'test'.
	v1 := 'test'.
	v1 := 5.

	v1 isInteger ifTrue: [ instance1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 2:15:38 pm (UTC)'!
isIsMessageOverriddenOnSubclass

	| v1 |

	v1 := ContextAppliersTestLeafClassA new.
	v1 := ContextAppliersTestLeafClassB new.

	v1 isSomeTypeMessage ifTrue: [ v1 someMessage ] ifFalse: [ v1 anotherMessage ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
isIsMessageReject

	| v1 |

	v1 := 5.
	v1 := 'test'.

	v1 isString ifFalse: [ v1 factorial ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 9:34:48 pm (UTC)'!
unaryMessageAnsweredWithALiteralBoolean

	| v1 |

	v1 := ContextAppliersTestLeafClassA new.
	v1 := ContextAppliersTestLeafClassB new.

	v1 hasSomeFeature ifTrue: [ v1 someMessage ] ifFalse: [ v1 anotherMessage ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to nil context' stamp: 'HAW 30/Dec/2026, 2:18:49 pm (UTC)'!
ifNilMessageCast

	| v1 |

	v1 := nil.

	v1 ifNil: [ v1 := Array new ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to nil context' stamp: 'HAW 30/Dec/2026, 6:18:11 pm (UTC)'!
ifNotNilMessageInCascade

	| v1 |

	v1 := nil.
	v1 := 1.

	v1 printString; ifNotNil: [ v1 + 1 ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to nil context' stamp: 'HAW 30/Dec/2026, 3:55:19 pm (UTC)'!
ifNotNilMessageRejects

	| v1 |

	v1 := Array new.

	v1 ifNotNil: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to nil context' stamp: 'HAW 30/Dec/2026, 3:53:26 pm (UTC)'!
ifNotNilMessageWithBlockArgument

	| v1 |

	v1 := nil.
	1 to: 2 do: [ :index |
		v1 ifNotNil: [ :v2 | v1 isEmpty. v2 isEmpty ].
		v1 := Array new ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to nil context' stamp: 'HAW 30/Dec/2026, 2:16:09 pm (UTC)'!
isNilMessageCast

	| v1 |

	v1 := nil.

	v1 isNil ifTrue: [ v1 := Array new ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to nil context' stamp: 'HAW 30/Dec/2026, 2:17:37 pm (UTC)'!
isNilMessageReject

	| v1 |

	v1 := nil.
	v1 := Array new.

	v1 isNil ifFalse: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to nil context' stamp: 'HAW 30/Dec/2026, 2:17:37 pm (UTC)'!
notNilMessageCast

	| v1 |

	v1 := nil.
	v1 := Array new.

	v1 notNil ifTrue: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to nil context' stamp: 'HAW 30/Dec/2026, 2:18:49 pm (UTC)'!
notNilMessageReject

	| v1 |

	v1 := nil.

	v1 notNil ifFalse: [ v1 := Array new ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to nil context' stamp: 'HAW 30/Dec/2026, 2:17:37 pm (UTC)'!
typeCastDistinctNil

	| v1 |

	v1 := nil.
	v1 := Array new.
	v1 := OrderedCollection new.

	v1 ~= nil ifTrue: [ v1 isEmpty ] ifFalse: [ v1 subclasses ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to nil context' stamp: 'HAW 30/Dec/2026, 2:16:09 pm (UTC)'!
typeCastEqualsNil

	| v1 |

	v1 := Array new.
	v1 := nil.

	v1 = nil ifTrue: [ v1 subclasses ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to nil context' stamp: 'HAW 30/Dec/2026, 2:17:04 pm (UTC)'!
typeCastEqualsNilIfFalse

	| v1 |

	v1 := nil.
	v1 := Array new.

	v1 = nil ifFalse: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'equals to nil context' stamp: 'HAW 30/Dec/2026, 2:17:04 pm (UTC)'!
typeCastNilEqualsObject

	| v1 |

	v1 := Array new.
	v1 := nil.

	nil = v1 ifTrue: [ v1 subclasses ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'disjunction / conjunction contexts' stamp: 'HAW 30/Dec/2026, 3:58:30 pm (UTC)'!
conjunctionCastDifferentTypes

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'some string'.
	v1 := 1.

	(v1 isCollection and: [ v1 class = String ]) ifTrue: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'disjunction / conjunction contexts' stamp: 'HAW 30/Dec/2026, 3:59:34 pm (UTC)'!
conjunctionNegated

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'some string'.
	v1 := Array new.

	(v1 class = OrderedCollection and: [ v1 isString ]) not ifTrue: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'disjunction / conjunction contexts' stamp: 'HAW 30/Dec/2026, 3:59:34 pm (UTC)'!
conjunctionOnlyOnOneSideContext

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'some string'.
	v1 := 1.

	(true and: [ v1 class = SmallInteger ]) ifTrue: [ v1 factorial ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'disjunction / conjunction contexts' stamp: 'HAW 30/Dec/2026, 5:09:23 pm (UTC)'!
conjunctionWithItsBlockInAVariable

	| v1 v2 |

	v1 := 'some string'.
	v1 := 1.
	v2 := [ v1 class = SmallInteger ].

	(v1 notNil and: v2) ifTrue: [ v1 factorial ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'disjunction / conjunction contexts' stamp: 'HAW 30/Dec/2026, 5:09:23 pm (UTC)'!
conjunctionWithManyStatementsInItsBlock

	| v1 |

	v1 := 'some string'.
	v1 := 1.

	(v1 notNil and: [ self someMessage. v1 class = SmallInteger ]) ifTrue: [ v1 factorial ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'disjunction / conjunction contexts' stamp: 'HAW 30/Dec/2026, 3:55:19 pm (UTC)'!
disjunctionCastDifferentTypes

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'some string'.
	v1 := 1.

	(v1 class = String or: [ v1 class = OrderedCollection ]) ifTrue: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'disjunction / conjunction contexts' stamp: 'HAW 30/Dec/2026, 3:57:26 pm (UTC)'!
disjunctionNegated

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'some string'.
	v1 := 1.

	(v1 class = OrderedCollection or: [ v1 isString ]) not ifTrue: [ v1 factorial ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'disjunction / conjunction contexts' stamp: 'HAW 30/Dec/2026, 3:59:34 pm (UTC)'!
manyConjunctionCastDifferentTypes

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'some string'.
	v1 := Array new.
	v1 := Set new.
	v1 := 1.
	v1 := Date today.

	((v1 class = Date) not and: [ (v1 class = SmallInteger) not ] and: [ (v1 class = String) not ])
		ifTrue: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'disjunction / conjunction contexts' stamp: 'HAW 30/Dec/2026, 3:59:34 pm (UTC)'!
manyDisjunctionCastDifferentTypes

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'some string'.
	v1 := Array new.
	v1 := Set new.
	v1 := 1.
	v1 := Date today.

	(v1 class = String or: [ v1 class = OrderedCollection ] or: [ v1 class = Array ] or: [ v1 class = Set ])
		ifTrue: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 6:46:47 pm (UTC)'!
assignmentOfIfNilMessageWithReturn

	| v1 v2 |

	v1 := nil.
	v1 := 1.

	v2 := v1 ifNil: [ ^self ].
	v1 + v2! !

!TypesWithContextAppliersTestMethods methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
disjunctionWithReturn

	| v1 v2 |

	v1 := nil.
	v1 := 1.
	v2 := nil.
	v2 := 'hello'.

	(v1 isNil or: [ v2 isNil ]) ifTrue: [ ^self ].
	v1 + v2 size! !

!TypesWithContextAppliersTestMethods methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
ifNilMessageWithItsBlockInAVariable

	| v1 v2 |

	v1 := nil.
	v1 := 1.
	v2 := [ self someMessage ].

	v1 ifNil: v2.
	v1 + 1! !

!TypesWithContextAppliersTestMethods methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:55:34 pm (UTC)'!
ifNilMessageWithReturn

	| v1 |

	v1 := nil.
	v1 := 1.

	v1 ifNil: [ ^self ].
	v1 + 1! !

!TypesWithContextAppliersTestMethods methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
ifNilMessageWithReturnAfterAStatement

	| v1 |

	v1 := nil.
	v1 := 1.

	v1 printString.
	v1 ifNil: [ ^self ].
	v1 + 1! !

!TypesWithContextAppliersTestMethods methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 6:46:48 pm (UTC)'!
ifNilMessageWithReturnInCascade

	| v1 |

	v1 := nil.
	v1 := 1.

	v1 printString; ifNil: [ ^self ].
	v1 + 1! !

!TypesWithContextAppliersTestMethods methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
ifNilMessageWithReturnInsideALoop

	| v1 |

	v1 := nil.
	v1 := 1.

	1 to: 2 do: [ :index | v1 ifNil: [ ^self ] ].
	v1 + 1! !

!TypesWithContextAppliersTestMethods methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:54:19 pm (UTC)'!
ifNilMessageWithoutReturn

	| v1 |

	v1 := nil.
	v1 := 1.

	v1 ifNil: [ self someMessage ].
	v1 + 1! !

!TypesWithContextAppliersTestMethods methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 6:46:48 pm (UTC)'!
ifNotNilMessageWithReturnInCascade

	| v1 |

	v1 := 1.
	v1 := nil.

	v1 printString; ifNotNil: [ ^self ].
	v1 isNil! !

!TypesWithContextAppliersTestMethods methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
isIsMessageWithReturnInOneBranch

	| v1 |

	v1 := OrderedCollection new.
	v1 := 1.

	v1 isCollection ifTrue: [ ^self ] ifFalse: [ v1 printString ].
	v1 + 1! !

!TypesWithContextAppliersTestMethods methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
isIsMessageWithReturnOnIfFalse

	| v1 |

	v1 := OrderedCollection new.
	v1 := 1.

	v1 isNumber ifFalse: [ ^self ].
	v1 + 1! !

!TypesWithContextAppliersTestMethods methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:56:21 pm (UTC)'!
isIsMessageWithReturnOnIfTrue

	| v1 |

	v1 := OrderedCollection new.
	v1 := 1.

	v1 isCollection ifTrue: [ ^self ].
	v1 + 1! !

!TypesWithContextAppliersTestMethods methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
typeCastWithReturnOnIfFalse

	| v1 |

	v1 := 'hello'.
	v1 := 1.

	v1 class = SmallInteger ifFalse: [ ^self ].
	v1 + 1! !

!TypesWithContextAppliersTestMethods methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
typeCastWithReturnOnIfTrue

	| v1 |

	v1 := 1.
	v1 := 'hello'.

	v1 class = SmallInteger ifTrue: [ ^self ].
	v1 first! !

!TypesWithContextAppliersTestMethods methodsFor: 'blocks of disjunction / conjunction contexts' stamp: 'HAW 30/Dec/2026, 6:12:34 pm (UTC)'!
conjunctionWithIsTypeMessage

	| v1 |

	v1 := 1.
	v1 := 'hello'.

	^v1 isString and: [ v1 isEmpty ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'blocks of disjunction / conjunction contexts' stamp: 'HAW 30/Dec/2026, 6:12:34 pm (UTC)'!
conjunctionWithNotNil

	| v1 |

	v1 := nil.
	v1 := 1.

	^v1 notNil and: [ v1 odd ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'blocks of disjunction / conjunction contexts' stamp: 'HAW 30/Dec/2026, 6:12:34 pm (UTC)'!
conjunctionWithNotNilAsCondition

	| v1 |

	v1 := nil.
	v1 := 1.

	(v1 notNil and: [ v1 odd ]) ifTrue: [ v1 + 1 ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'blocks of disjunction / conjunction contexts' stamp: 'HAW 30/Dec/2026, 6:12:34 pm (UTC)'!
disjunctionWithIsNil

	| v1 |

	v1 := nil.
	v1 := 1.

	^v1 isNil or: [ v1 odd ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'blocks of disjunction / conjunction contexts' stamp: 'HAW 30/Dec/2026, 6:12:34 pm (UTC)'!
manyConjunctionWithNotNil

	| v1 v2 |

	v1 := nil.
	v1 := 1.
	v2 := nil.
	v2 := 2.

	^v1 notNil and: [ v2 notNil ] and: [ v1 + v2 > 2 ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'blocks of disjunction / conjunction contexts' stamp: 'HAW 30/Dec/2026, 6:12:34 pm (UTC)'!
manyDisjunctionWithIsNil

	| v1 v2 |

	v1 := nil.
	v1 := 1.
	v2 := nil.
	v2 := 2.

	^v1 isNil or: [ v2 isNil ] or: [ v1 + v2 > 2 ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'message sends context' stamp: 'HAW 30/Dec/2026, 6:18:11 pm (UTC)'!
assignmentOfMessageSendToCastedVariable

	| v1 v2 |

	v1 := nil.
	v1 := 1.

	v1 ifNotNil: [ v2 := v1 yourself ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'message sends context' stamp: 'HAW 30/Dec/2026, 6:18:11 pm (UTC)'!
cascadeToCastedVariable

	| v1 |

	v1 := nil.
	v1 := 1.

	v1 ifNotNil: [ v1 printString; yourself ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'message sends context' stamp: 'HAW 30/Dec/2026, 6:17:12 pm (UTC)'!
messageSendChainToCastedVariable

	| v1 |

	v1 := nil.
	v1 := 1.

	v1 ifNotNil: [ v1 yourself yourself ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'message sends context' stamp: 'HAW 30/Dec/2026, 6:17:12 pm (UTC)'!
messageSendNotUnderstoodByARejectedType

	| v1 |

	v1 := nil.
	v1 := 1.

	v1 ifNotNil: [ v1 odd ]! !

!TypesWithContextAppliersTestMethods methodsFor: 'message sends context' stamp: 'HAW 30/Dec/2026, 6:16:08 pm (UTC)'!
messageSendToCastedVariable

	| v1 |

	v1 := nil.
	v1 := 1.

	v1 ifNotNil: [ v1 yourself ]! !

!ClosureTypeExamples methodsFor: 'as yet unclassified' stamp: 'HAW 31/Dec/2018, 6:36:06 pm (UTC)'!
inject: thisValue into: binaryBlock
	"Accumulate a running value associated with evaluating the argument,
	binaryBlock, with the current value of the argument, thisValue, and the
	receiver as block arguments. For instance, to sum the numeric elements
	of a collection, aCollection inject: 0 into: [:subTotal :next | subTotal +
	next]."

	| nextValue |
	nextValue _ thisValue.
	self do: [:each :v | nextValue _ binaryBlock value: nextValue value: each].
	^nextValue! !

!ClosureTypeExamples methodsFor: 'as yet unclassified' stamp: 'HAW 3/Jan/2019, 1:47:14 pm (UTC)'!
m1

	| t1 t2 |

	t1 := 1.
	t2 := 5.

	^[ |c1t0|
		c1t0 := 20.
		t1 := t1 + t2 + c1t0 ].

	! !

!ClosureTypeExamples methodsFor: 'as yet unclassified' stamp: 'HAW 2/Jan/2019, 12:51:14 pm (UTC)'!
m1: p1
   | t1 |

   t1 := 0.   "<-- it will save SmallInteger in (method additionalState contextTypesAt: 1) at: 2."
   [ | t2 | t2 := 'hello' ] value. "<-- it will save String in (method additionalState contextTypesAt: 2) at: 1"

   [ | t3 | t3 := 3.14 ] value. "<-- it will save Float in (method additionalState contextTypesAt: 3) at: 1"! !

!ClosureTypeExamples methodsFor: 'as yet unclassified' stamp: 'HAW 31/Dec/2018, 2:16:44 pm (UTC)'!
m1_read_temp

	| t1 |

	t1 := 1.
	[t1 + 1 ] value.

	^t1! !

!ClosureTypeExamples methodsFor: 'as yet unclassified' stamp: 'HAW 31/Dec/2018, 2:17:01 pm (UTC)'!
m1_read_write_temp

	| t1 |

	t1 := 1.
	[ t1 := t1 + 1 ] value.

	^t1! !

!ClosureTypeExamples methodsFor: 'as yet unclassified' stamp: 'HAW 27/Feb/2019, 5:14:41 pm (UTC)'!
m1_temps_not_in_block_read_temp

	| n1 n2 t1 |

	t1 := 1.
	[t1 + 1 ] value.

	n1 := n2 := 'hola'.
	n1 size + n2 size.

	^t1! !

!ClosureTypeExamples methodsFor: 'as yet unclassified' stamp: 'HAW 31/Dec/2018, 2:20:03 pm (UTC)'!
m1_temps_not_in_block_read_write_temp

	| n1 n2 t1 |

	t1 := 1.
	[t1 := t1 + 1 ] value.

	n1 := n2 := 2.
	n1 := n1 + n2.

	^t1! !

!ClosureTypeExamples methodsFor: 'as yet unclassified' stamp: 'HAW 31/Dec/2018, 2:17:32 pm (UTC)'!
m1_write_temp_outside_block

	| t1 |

	t1 := 1.
	[ t1 + 1 ] value.

	t1 := 2.

	^t1! !

!ClosureTypeExamples methodsFor: 'as yet unclassified' stamp: 'HAW 2/Jan/2019, 12:51:51 pm (UTC)'!
m10
   | t1 |

   t1 := 0.   "<-- it will save SmallInteger in (method additionalState contextTypesAt: 1) at: 2."
   [ | t2 | t2 := 'hello' ] value. "<-- it will save String in (method additionalState contextTypesAt: 2) at: 1"

   [ | t3 | t3 := 3.14 ] value. "<-- it will save Float in (method additionalState contextTypesAt: 3) at: 1"! !

!ClosureTypeExamples methodsFor: 'as yet unclassified' stamp: 'HAW 31/Dec/2018, 3:11:06 pm (UTC)'!
m2

	| t1 t2 |

	[ t1 := 1. t1 + 1.
	t2 := 2 ].
! !

!ClosureTypeExamples methodsFor: 'as yet unclassified' stamp: 'HAW 31/Dec/2018, 2:22:05 pm (UTC)'!
m2_block_with_arguments

	"
	self new m2_block_with_arguments
	"
	| n1 n2 t1 |

	t1 := 1.
	[ :a | t1 := t1 + a ] value: 1.

	n1 := n2 := 2.
	n1 := n1 + n2.

	^t1! !

!ClosureTypeExamples methodsFor: 'as yet unclassified' stamp: 'HAW 1/Jan/2019, 2:06:57 pm (UTC)'!
m3
"
self new m3
"
	| a1 t1 t2 |

	t1 := 1.

	a1  := [  |t3|
	t3 := 'hola'.
	t1 := 1. t1 + 1.
	t2 := 2 ].

	a1 value.
! !

!ClosureTypeExamples methodsFor: 'as yet unclassified' stamp: 'HAW 27/Feb/2019, 5:19:08 pm (UTC)'!
m4_many_temps_in_remote_vector

	| t1 t2 t3 |

	[ t1 := 1 ] value.
	[ t2 := 'hello' ] value.

	t3 := t1 + t2 size.

	^t3! !

!ClosureTypeExamples methodsFor: 'as yet unclassified' stamp: 'HAW 27/Feb/2019, 5:30:01 pm (UTC)'!
m5_many_temps_in_remote_vector_with_block_params_and_temps

	| t1 t2 t3 |

	t3 := 11.

	[ :p1 :p2 | | b1t1 b1t2 |
		t1 := 1.
		b1t1 := 10.
		b1t2 := b1t1 + 1 ] value: 1 value: 2.

	[ :p1 | |b2t1 |
		t2 := 'hello'.
		b2t1 := 20 ] value: 3.

	t3 := t1 + t2 size.

	^t3! !

!PerfomanceTest class methodsFor: 'as yet unclassified' stamp: 'HAW 1/Nov/2018, 3:24:48 pm (UTC)'!
aconcaguaTime

	"
	self aconcaguaTime
	"

	^ self timeToRunTestsOf: 'Aconcagua' ! !

!PerfomanceTest class methodsFor: 'as yet unclassified' stamp: 'HAW 23/Sep/2018, 12:53:02 am (UTC)'!
chaltenTime

	"
	self chaltenTime
	"

	^ self timeToRunTestsOf: 'Chalten'! !

!PerfomanceTest class methodsFor: 'as yet unclassified' stamp: 'HAW 1/Nov/2018, 3:35:04 pm (UTC)'!
kernelTestsTime

	"
	self kernelTestsTime
	"

	^#('Tests-Exceptions' "'Tests-Kernel-Numbers'" "'Tests-Kernel'" 'Tests-Kernel-Chronology' 'Tests-Collections' "'Tests-System'" 'Tests-Kernel-Classes' 'Tests-Collections-Arrayed')
		sum: [ :aCategory |  self timeToRunTestsOf: aCategory ].
	! !

!PerfomanceTest class methodsFor: 'as yet unclassified' stamp: 'HAW 1/Nov/2018, 3:36:38 pm (UTC)'!
refactoringTime

	"
	self refactoringTime
	"

	^self timeToRunTestsOf: 'Refactoring'.
	! !

!PerfomanceTest class methodsFor: 'as yet unclassified' stamp: 'HAW 1/Nov/2018, 3:26:02 pm (UTC)'!
ticTacToeTime

	"
	self ticTacToeTime
	"

	^ self timeToRunTestsOf: 'TicTacToe'! !

!PerfomanceTest class methodsFor: 'as yet unclassified' stamp: 'HAW 23/Sep/2018, 12:51:11 am (UTC)'!
timeToRunTestsOf: aCategoryBeginName

	| suite testCases |

	testCases := TestCase allSubclasses select: [:aTestCase | aTestCase category beginsWith: aCategoryBeginName ].
	suite := TestSuite forTestCaseClasses: testCases named: ' tests'.

	^[ suite run ] timeToRun.
! !

!TypeInfoRootTestClass methodsFor: 'test data' stamp: 'HAW 19/Feb/2019, 5:52:25 pm (UTC)'!
implementedOnAll: p1

	self subclassResponsibility ! !

!TypeInfoRootTestClass methodsFor: 'test data' stamp: 'HAW 21/Dec/2026, 7:02:15 pm (UTC)'!
implementedOnRootAndActualImplementorsTest! !

!TypeInfoRootTestClass methodsFor: 'test data' stamp: 'HAW 19/Feb/2019, 5:51:50 pm (UTC)'!
implementedOnRootAndSibling1: p1

	^p1! !

!TypeInfoRootTestClass methodsFor: 'test data' stamp: 'HAW 19/Feb/2019, 5:50:51 pm (UTC)'!
implementedOnRootOnly: p1! !

!TypeInfoRootTestClass methodsFor: 'test data' stamp: 'HAW 10/Aug/2019, 3:48:33 pm (UTC)'!
implementedOnSibling1Only

	self subclassResponsibility ! !

!TypeInfoRootTestClass methodsFor: 'test data' stamp: 'HAW 18/Dec/2026, 8:15:22 pm (UTC)'!
implementedOnSibling1ReturningSelf

	self subclassResponsibility! !

!TypeInfoRootTestClass methodsFor: 'test data' stamp: 'HAW 16/Oct/2018, 2:17:17 am (UTC)'!
ivroot: anObject

	ivroot := anObject ! !

!TypeInfoRootTestClass class methodsFor: 'raw types size' stamp: 'HAW 16/Oct/2018, 4:07:21 am (UTC)'!
instanceVariableRawTypesSizeFor: anInstVarName

	^ 2! !

!TypeInfoSibling1TestClass methodsFor: 'test data' stamp: 'HAW 19/Feb/2019, 5:52:40 pm (UTC)'!
implementedOnAll: p1

	^1! !

!TypeInfoSibling1TestClass methodsFor: 'test data' stamp: 'HAW 19/Feb/2019, 5:50:38 pm (UTC)'!
implementedOnRootAndSibling1: p1! !

!TypeInfoSibling1TestClass methodsFor: 'test data' stamp: 'HAW 19/Feb/2019, 5:51:11 pm (UTC)'!
implementedOnSibling1AndSibling2: p1! !

!TypeInfoSibling1TestClass methodsFor: 'test data' stamp: 'HAW 10/Aug/2019, 3:48:47 pm (UTC)'!
implementedOnSibling1Only

	^1! !

!TypeInfoSibling1TestClass methodsFor: 'test data' stamp: 'HAW 18/Dec/2026, 8:15:22 pm (UTC)'!
implementedOnSibling1ReturningSelf

	^self! !

!TypeInfoSibling1TestClass methodsFor: 'test data' stamp: 'HAW 2/Nov/2018, 11:31:27 am (UTC)'!
ivsibling1: anObject
	"
	IVTISibling1 initializeInstanceVariablesRawTypes.
	self new ivsibling1: 1.0
	"
	ivsibling1 := anObject ! !

!TypeInfoSibling1TestClass class methodsFor: 'raw types size' stamp: 'HAW 16/Oct/2018, 4:07:21 am (UTC)'!
instanceVariableRawTypesSizeFor: anInstVarName

	^ 3! !

!TypeInfoSibling2TestClass methodsFor: 'test data' stamp: 'HAW 19/Feb/2019, 5:53:01 pm (UTC)'!
implementedOnAll: p1

	^1/2! !

!TypeInfoSibling2TestClass methodsFor: 'test data' stamp: 'HAW 19/Feb/2019, 5:51:11 pm (UTC)'!
implementedOnSibling1AndSibling2: p1! !

!TypeInfoSibling2TestClass class methodsFor: 'raw types size' stamp: 'HAW 16/Oct/2018, 4:07:21 am (UTC)'!
instanceVariableRawTypesSizeFor: anInstVarName

	^ 3! !

!TypeCast methodsFor: 'applying' stamp: 'HAW 20/Aug/2019, 10:47:03 pm (UTC)'!
applyTo: aParseNode using: originalTypes

	^(self isFor: aParseNode)
		ifTrue: [ self cast: originalTypes ]
		ifFalse: [ originalTypes ]! !

!TypeCast methodsFor: 'testing' stamp: 'HAW 20/Aug/2019, 1:31:36 am (UTC)'!
isFor: aParseNode

	^objetToCast isSameAs: aParseNode! !

!TypeCast methodsFor: 'casting' stamp: 'HAW 23/Aug/2019, 6:54:10 pm (UTC)'!
cast: originalTypes

	self subclassResponsibility! !

!ManyTypesCast methodsFor: 'casting' stamp: 'HAW 20/Aug/2019, 11:30:54 pm (UTC)'!
cast: originalTypes

	| newTypes |

	newTypes := originalTypes select: [ :aType | self shouldKeep: aType ].

	^newTypes ! !

!ManyTypesCast methodsFor: 'casting - private' stamp: 'HAW 20/Aug/2019, 11:37:49 pm (UTC)'!
does: aType withoutRejectionsIncludesBehavior: aTypeToCastTo

	^(aType includesBehavior: aTypeToCastTo) and: [ self is: aType notRejectedInSubclassesOf: aTypeToCastTo ]! !

!ManyTypesCast methodsFor: 'casting - private' stamp: 'HAW 20/Aug/2019, 11:38:48 pm (UTC)'!
is: aType notRejectedInSubclassesOf: aTypeToCastTo

	^(self typeToRejectSubclassesOf: aTypeToCastTo) noneSatisfy: [ :aTypeToReject | aType includesBehavior: aTypeToReject ]! !

!ManyTypesCast methodsFor: 'casting - private' stamp: 'HAW 20/Aug/2019, 11:35:01 pm (UTC)'!
shouldKeep: aType

	^typesToCastTo anySatisfy: [ :aTypeToCastTo | self does: aType withoutRejectionsIncludesBehavior: aTypeToCastTo ]
	! !

!ManyTypesCast methodsFor: 'casting - private' stamp: 'HAW 20/Aug/2019, 11:38:57 pm (UTC)'!
typeToRejectSubclassesOf: aTypeToCastTo

	^typesToReject select: [ :aTypeToReject | aTypeToReject inheritsFrom: aTypeToCastTo ]! !

!ManyTypesCast methodsFor: 'initialization' stamp: 'HAW 20/Aug/2019, 7:58:29 pm (UTC)'!
initializeTo: aTypesToCastTo rejecting: aTypesToReject of: anObjectToCast

	typesToCastTo := aTypesToCastTo.
	typesToReject := aTypesToReject.
	objetToCast := anObjectToCast ! !

!ManyTypesCast class methodsFor: 'instance creation' stamp: 'HAW 20/Aug/2019, 7:57:59 pm (UTC)'!
to: aTypesToCastTo rejecting: aTypesToReject of: anObjectToCast

	^self new initializeTo: aTypesToCastTo rejecting: aTypesToReject of: anObjectToCast! !

!OneTypeCast methodsFor: 'initialization' stamp: 'HAW 20/Aug/2019, 11:16:09 pm (UTC)'!
initializeTo: aTypeToCastTo of: anObjectToCast

	typeToCastTo := aTypeToCastTo.
	objetToCast := anObjectToCast ! !

!OneTypeCast class methodsFor: 'instance creation' stamp: 'HAW 20/Aug/2019, 11:16:24 pm (UTC)'!
to: aTypeToCastTo of: anObjectToCast

	^self new initializeTo: aTypeToCastTo of: anObjectToCast! !

!EqualTypeCast methodsFor: 'casting' stamp: 'HAW 20/Aug/2019, 1:34:47 am (UTC)'!
cast: originalTypes

	^ { typeToCastTo }! !

!EqualTypeReject methodsFor: 'casting' stamp: 'HAW 20/Aug/2019, 11:28:00 pm (UTC)'!
cast: originalTypes

	^ originalTypes reject: [ :aType | aType = typeToCastTo ]! !

!IsKindOfTypeCast methodsFor: 'casting' stamp: 'HAW 20/Aug/2019, 1:34:47 am (UTC)'!
cast: originalTypes

	^originalTypes select: [ :aType | aType includesBehavior: typeToCastTo ].! !

!IsKindOfTypeReject methodsFor: 'casting' stamp: 'HAW 20/Aug/2019, 11:28:00 pm (UTC)'!
cast: originalTypes

	^originalTypes reject: [ :aType | aType includesBehavior: typeToCastTo ]! !

!TypeCastApplier methodsFor: 'applying' stamp: 'HAW 21/Aug/2019, 12:06:44 am (UTC)'!
applyTo: aParseNode with: originalTypes

	self subclassResponsibility ! !

!TypeCastApplier methodsFor: 'applying' stamp: 'HAW 20/Aug/2019, 1:55:22 am (UTC)'!
typesIfCasting: aParseNode using: originalTypes ifNot: aNotBlock

	self subclassResponsibility ! !

!TypeCastApplier methodsFor: 'applying' stamp: 'HAW 20/Aug/2019, 1:55:34 am (UTC)'!
typesIfRejecting: aParseNode using: originalTypes

	self subclassResponsibility ! !

!TypeCastApplier methodsFor: 'receiver types' stamp: 'HAW 21/Aug/2019, 5:36:33 pm (UTC)'!
initialize

	receiverTypes := IdentityDictionary new! !

!TypeCastApplier methodsFor: 'receiver types' stamp: 'HAW 21/Aug/2019, 5:36:19 pm (UTC)'!
receiverTypesFor: aMessageNode in: actualMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	^receiverTypes
		at: aMessageNode receiverOrCascadeReceiver
		ifAbsentPut: [ aMessageNode receiverTypesIn: actualMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons castingWith: self ].

! !

!EffectiveTypeCastApplier methodsFor: 'adding' stamp: 'HAW 21/Aug/2019, 9:29:31 pm (UTC)'!
addTypeCasts: aCollectionOfRejections

	rejections addAll: aCollectionOfRejections.
	receiverTypes removeAll	! !

!EffectiveTypeCastApplier methodsFor: 'applying' stamp: 'HAW 19/Aug/2019, 6:25:39 pm (UTC)'!
applyTo: aParseNode with: originalTypes

	^self typesIfCasting: aParseNode using: originalTypes ifNot: [ self typesIfRejecting: aParseNode using: originalTypes ]! !

!EffectiveTypeCastApplier methodsFor: 'applying' stamp: 'HAW 20/Aug/2019, 1:34:55 am (UTC)'!
typesIfCasting: aParseNode using: originalTypes ifNot: aNotBlock

	^casts
		detect: [ :aCastType | aCastType isFor: aParseNode ]
		ifFound: [ :aCastType | aCastType cast: originalTypes ]
		ifNone: [ previous typesIfCasting: aParseNode using: originalTypes ifNot: aNotBlock ]! !

!EffectiveTypeCastApplier methodsFor: 'applying' stamp: 'HAW 21/Aug/2019, 9:18:06 pm (UTC)'!
typesIfRejecting: aParseNode using: originalTypes

	| newTypes |

	newTypes := rejections
		inject: originalTypes
		into: [ :leftTypes :aRejectType | aRejectType applyTo: aParseNode using: leftTypes ].

	^previous typesIfRejecting: aParseNode using: newTypes! !

!EffectiveTypeCastApplier methodsFor: 'initialization' stamp: 'HAW 21/Aug/2019, 9:18:06 pm (UTC)'!
initializeCasts: aCollectionOfCasts rejections: aCollectionOfRejections previous: aPreviousCastingStrategy

	casts := aCollectionOfCasts.
	rejections := aCollectionOfRejections.
	previous := aPreviousCastingStrategy.
	! !

!EffectiveTypeCastApplier methodsFor: 'previous' stamp: 'HAW 19/Aug/2019, 6:03:58 pm (UTC)'!
previous

	^previous! !

!EffectiveTypeCastApplier class methodsFor: 'instance creation' stamp: 'HAW 19/Aug/2019, 11:02:47 pm (UTC)'!
casts: aCollectionOfCasts rejections: aCollectionOfRejections previous: aPreviousCastingStrategy

	^self new initializeCasts: aCollectionOfCasts rejections: aCollectionOfRejections previous: aPreviousCastingStrategy
! !

!EffectiveTypeCastApplier class methodsFor: 'instance creation' stamp: 'HAW 19/Aug/2019, 11:03:46 pm (UTC)'!
previous: aPreviousCastingStrategy

	^self
		casts: OrderedCollection new
		rejections: OrderedCollection new
		previous: aPreviousCastingStrategy ! !

!NoTypeCastApplier methodsFor: 'applying' stamp: 'HAW 21/Aug/2019, 12:02:54 am (UTC)'!
applyTo: aParseNode with: originalTypes

	^originalTypes ! !

!NoTypeCastApplier methodsFor: 'applying' stamp: 'HAW 19/Aug/2019, 6:27:52 pm (UTC)'!
typesIfCasting: aParseNode using: originalTypes ifNot: aNotBlock

	^aNotBlock value! !

!NoTypeCastApplier methodsFor: 'applying' stamp: 'HAW 19/Aug/2019, 6:34:01 pm (UTC)'!
typesIfRejecting: aParseNode using: originalTypes

	^originalTypes ! !

!TypeCastApplierBuilder methodsFor: 'type casts' stamp: 'HAW 20/Aug/2019, 10:55:33 pm (UTC)'!
addAfterMessageTypeCastsTo: aCastingStrategy

	self subclassResponsibility ! !

!TypeCastApplierBuilder methodsFor: 'building' stamp: 'HAW 20/Aug/2019, 2:01:59 am (UTC)'!
for: aBlockNode previous: aPreviousCastingStrategy

	self subclassResponsibility ! !

!EffectiveTypeCastApplierBuilder methodsFor: 'building cast' stamp: 'HAW 20/Aug/2019, 10:53:47 pm (UTC)'!
buildTypeCast

	self subclassResponsibility ! !

!EffectiveTypeCastApplierBuilder methodsFor: 'building cast' stamp: 'HAW 20/Aug/2019, 10:53:42 pm (UTC)'!
buildTypeReject

	self subclassResponsibility ! !

!EffectiveTypeCastApplierBuilder methodsFor: 'type casts' stamp: 'HAW 20/Aug/2019, 10:56:15 pm (UTC)'!
addAfterMessageTypeCastsTo: aCastingStrategy

	aCastingStrategy addTypeCasts: afterMessageTypeCasts ! !

!EffectiveTypeCastApplierBuilder methodsFor: 'building applier' stamp: 'HAW 21/Aug/2019, 5:16:29 pm (UTC)'!
buildCastApplierBefore: aPreviousCastingStrategy

	 self subclassResponsibility ! !

!EffectiveTypeCastApplierBuilder methodsFor: 'building applier' stamp: 'HAW 21/Aug/2019, 5:15:43 pm (UTC)'!
buildRejectApplierBefore: aPreviousCastingStrategy

	 self subclassResponsibility ! !

!EffectiveTypeCastApplierBuilder methodsFor: 'building applier' stamp: 'HAW 21/Aug/2019, 5:17:23 pm (UTC)'!
for: aBlockNode previous: aPreviousCastingApplier

	aBlockNode = castingBlock ifTrue: [ ^self buildCastApplierBefore: aPreviousCastingApplier ].
	aBlockNode = rejectingBlock ifTrue: [ ^self buildRejectApplierBefore: aPreviousCastingApplier ].

	^EffectiveTypeCastApplier previous: aPreviousCastingApplier ! !

!EffectiveTypeCastApplierBuilder methodsFor: 'initialization' stamp: 'HAW 22/Aug/2019, 12:36:56 am (UTC)'!
addToAfterMessageTypeCasts: aTypeCastBlockBuilder ifReturns: anArgumentBlock

	anArgumentBlock isBlockNode
		ifTrue: [ anArgumentBlock returns
			ifTrue: [ afterMessageTypeCasts add: aTypeCastBlockBuilder value ]].
! !

!EffectiveTypeCastApplierBuilder methodsFor: 'initialization' stamp: 'HAW 22/Aug/2019, 12:35:15 am (UTC)'!
initializeAfterMessageTypeCasts

	afterMessageTypeCasts := OrderedCollection new.
	self
		addToAfterMessageTypeCasts: [ self buildTypeReject ] ifReturns: castingBlock;
		addToAfterMessageTypeCasts: [ self buildTypeCast ] ifReturns: rejectingBlock

	! !

!IsKindOfManyTypeCastApplierBuilder methodsFor: 'building applier' stamp: 'HAW 21/Aug/2019, 5:17:40 pm (UTC)'!
buildCastApplierBefore: aPreviousCastingApplier

	^EffectiveTypeCastApplier
		casts: (OrderedCollection with: self buildTypeCast)
		rejections: OrderedCollection new
		previous: aPreviousCastingApplier! !

!IsKindOfManyTypeCastApplierBuilder methodsFor: 'building applier' stamp: 'HAW 21/Aug/2019, 5:17:45 pm (UTC)'!
buildRejectApplierBefore: aPreviousCastingApplier

	^EffectiveTypeCastApplier
		casts: OrderedCollection new
		rejections: (OrderedCollection with: self buildTypeReject)
		previous: aPreviousCastingApplier! !

!IsKindOfManyTypeCastApplierBuilder methodsFor: 'building cast' stamp: 'HAW 20/Aug/2019, 10:58:08 pm (UTC)'!
buildTypeCast

	^ManyTypesCast to: typesToCastTo rejecting: typesToReject of: objectToCast! !

!IsKindOfManyTypeCastApplierBuilder methodsFor: 'building cast' stamp: 'HAW 20/Aug/2019, 11:23:11 pm (UTC)'!
buildTypeReject

	^ManyTypesCast to: typesToReject rejecting: typesToCastTo of: objectToCast! !

!IsKindOfManyTypeCastApplierBuilder methodsFor: 'initialization' stamp: 'HAW 20/Aug/2019, 11:05:59 pm (UTC)'!
initializeTo: aTypesToCastTo rejecting: aTypesToRejet on: anObjectToCast during: aBlockToCastType rejectingDuring: aBlockToRejectType

	typesToCastTo := aTypesToCastTo.
	typesToReject := aTypesToRejet.
	objectToCast := anObjectToCast.
	castingBlock := aBlockToCastType.
	rejectingBlock := aBlockToRejectType.
	self initializeAfterMessageTypeCasts
	! !

!IsKindOfManyTypeCastApplierBuilder class methodsFor: 'instance creation' stamp: 'HAW 20/Aug/2019, 7:42:48 pm (UTC)'!
to: aTypesToCastTo rejecting: aTypesToRejet on: anObjectToCast during: aBlockToCastType rejectingDuring: aBlockToRejectType

	^self new initializeTo: aTypesToCastTo rejecting: aTypesToRejet on: anObjectToCast during: aBlockToCastType rejectingDuring: aBlockToRejectType ! !

!OneTypeCastApplierBuilder methodsFor: 'initialization' stamp: 'HAW 20/Aug/2019, 11:03:19 pm (UTC)'!
initializeTo: aType on: anObjectToCast during: aBlockToCastType rejectingDuring: aBlockToRejectType

	castType := aType .
	objectToCast := anObjectToCast.
	castingBlock := aBlockToCastType.
	rejectingBlock := aBlockToRejectType.
	self initializeAfterMessageTypeCasts.
! !

!OneTypeCastApplierBuilder class methodsFor: 'instance creation' stamp: 'HAW 20/Aug/2019, 11:02:26 pm (UTC)'!
to: aClass on: anObject during: aBlockToCastType

	^self to: aClass on: anObject during: aBlockToCastType rejectingDuring: BlockNode empty
	! !

!OneTypeCastApplierBuilder class methodsFor: 'instance creation' stamp: 'HAW 20/Aug/2019, 11:02:34 pm (UTC)'!
to: aType on: anObjectToCast during: aBlockToCastType rejectingDuring: aBlockToRejectType

	^self new initializeTo: aType on: anObjectToCast during: aBlockToCastType rejectingDuring: aBlockToRejectType ! !

!OneTypeCastApplierBuilder class methodsFor: 'instance creation' stamp: 'HAW 20/Aug/2019, 11:02:45 pm (UTC)'!
toUndefinedObjectOn: anObjectToCast during: aBlockToCastType

	^self to: UndefinedObject on: anObjectToCast during: aBlockToCastType rejectingDuring: BlockNode empty! !

!OneTypeCastApplierBuilder class methodsFor: 'instance creation' stamp: 'HAW 20/Aug/2019, 11:02:54 pm (UTC)'!
toUndefinedObjectOn: anObjectToCast during: aBlockToCastType rejectingDuring: aBlockToRejectType

	^self to: UndefinedObject on: anObjectToCast during: aBlockToCastType rejectingDuring: aBlockToRejectType ! !

!OneTypeCastApplierBuilder class methodsFor: 'instance creation' stamp: 'HAW 20/Aug/2019, 11:03:03 pm (UTC)'!
toUndefinedObjectOn: anObjectToCast rejectingDuring: aBlockToRejectType

	^self to: UndefinedObject on: anObjectToCast during: BlockNode empty rejectingDuring: aBlockToRejectType ! !

!EqualsTypeCastApplierBuilder methodsFor: 'building applier' stamp: 'HAW 21/Aug/2019, 5:17:31 pm (UTC)'!
buildCastApplierBefore: aPreviousCastingApplier

	 ^EffectiveTypeCastApplier
		casts: (OrderedCollection with: self buildTypeCast)
		rejections: OrderedCollection new
		previous: aPreviousCastingApplier! !

!EqualsTypeCastApplierBuilder methodsFor: 'building applier' stamp: 'HAW 21/Aug/2019, 5:17:36 pm (UTC)'!
buildRejectApplierBefore: aPreviousCastingApplier

	 ^EffectiveTypeCastApplier
		casts: OrderedCollection new
		rejections: (OrderedCollection with: self buildTypeReject)
		previous: aPreviousCastingApplier! !

!EqualsTypeCastApplierBuilder methodsFor: 'building cast' stamp: 'HAW 20/Aug/2019, 11:15:22 pm (UTC)'!
buildTypeCast

	^EqualTypeCast to: castType of: objectToCast! !

!EqualsTypeCastApplierBuilder methodsFor: 'building cast' stamp: 'HAW 20/Aug/2019, 11:26:45 pm (UTC)'!
buildTypeReject

	^EqualTypeReject to: castType of: objectToCast! !

!IsKindOfTypeCastApplierBuilder methodsFor: 'building applier' stamp: 'HAW 21/Aug/2019, 5:17:50 pm (UTC)'!
buildCastApplierBefore: aPreviousCastingApplier

	^EffectiveTypeCastApplier
		casts: (OrderedCollection with: self buildTypeCast)
		rejections: OrderedCollection new
		previous: aPreviousCastingApplier
	! !

!IsKindOfTypeCastApplierBuilder methodsFor: 'building applier' stamp: 'HAW 21/Aug/2019, 5:17:54 pm (UTC)'!
buildRejectApplierBefore: aPreviousCastingApplier

	^EffectiveTypeCastApplier
		casts: OrderedCollection new
		rejections: (OrderedCollection with: self buildTypeReject)
		previous: aPreviousCastingApplier
	! !

!IsKindOfTypeCastApplierBuilder methodsFor: 'building cast' stamp: 'HAW 20/Aug/2019, 10:49:30 pm (UTC)'!
buildTypeCast

	^IsKindOfTypeCast to: castType of: objectToCast! !

!IsKindOfTypeCastApplierBuilder methodsFor: 'building cast' stamp: 'HAW 20/Aug/2019, 11:26:45 pm (UTC)'!
buildTypeReject

	^IsKindOfTypeReject to: castType of: objectToCast! !

!NoTypeCastApplierBuilder methodsFor: 'type casts' stamp: 'HAW 20/Aug/2019, 10:55:33 pm (UTC)'!
addAfterMessageTypeCastsTo: aCastingStrategy

	! !

!NoTypeCastApplierBuilder methodsFor: 'building' stamp: 'HAW 21/Aug/2019, 5:17:59 pm (UTC)'!
for: aBlockNode previous: aPreviousCastingApplier

	"I don't use NoCastingTypeApplier because rejects can be added to the strategy for example
	when: x ifNil: [ ^... ] - Hernan"
	^EffectiveTypeCastApplier previous: aPreviousCastingApplier ! !

!TypeChecker methodsFor: 'showing results' stamp: 'HAW 3/May/2020, 9:56:18 pm (UTC)'!
showResultsWith: aLabelTrail

	| showProblems |

	showProblems := self hasProblems and: [ self confirm: 'There were problems during the type check.\Do you want to see them' withNewLines ].
	(showProblems not and: [ self hasNoErrorsAndWarnings ]) ifTrue: [  ^self inform: 'There are no type errors or warnings' ].

	TypeCheckingResultWindow openFor: self labelTrail: aLabelTrail showingProblems: showProblems ! !

!TypeChecker methodsFor: 'problems' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
problems

	self subclassResponsibility! !

!TypeChecker methodsFor: 'problems' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
problemsDetect: aCondition ifNone: noneBlock

	self subclassResponsibility! !

!TypeChecker methodsFor: 'problems' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
problemsSize

	self subclassResponsibility! !

!TypeChecker methodsFor: 'warnings' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
warnings

	self subclassResponsibility! !

!TypeChecker methodsFor: 'warnings' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
warningsDetect: aCondition ifNone: aNoneBlock

	self subclassResponsibility! !

!TypeChecker methodsFor: 'warnings' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
warningsIsEmpty

	self subclassResponsibility! !

!TypeChecker methodsFor: 'warnings' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
warningsSize

	self subclassResponsibility! !

!TypeChecker methodsFor: 'errors' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
errors

	self subclassResponsibility! !

!TypeChecker methodsFor: 'errors' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
errorsAndWarnings

	self subclassResponsibility! !

!TypeChecker methodsFor: 'errors' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
errorsDetect: aCondition ifNone: aNoneBlock

	self subclassResponsibility! !

!TypeChecker methodsFor: 'errors' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
errorsIsEmpty

	self subclassResponsibility! !

!TypeChecker methodsFor: 'errors' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
errorsSize

	self subclassResponsibility! !

!TypeChecker methodsFor: 'type checking' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
value

	self subclassResponsibility! !

!TypeChecker methodsFor: 'testing' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
hasErrors

	self subclassResponsibility! !

!TypeChecker methodsFor: 'testing' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
hasErrorsOrWarnings

	self subclassResponsibility! !

!TypeChecker methodsFor: 'testing' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
hasNoErrorsAndWarnings

	self subclassResponsibility! !

!TypeChecker methodsFor: 'testing' stamp: 'HAW 12/Aug/2019, 1:36:14 am (UTC)'!
hasProblems

	self subclassResponsibility! !

!ManyMethodsTypeChecker methodsFor: 'errors' stamp: 'HAW 12/Aug/2019, 2:12:52 am (UTC)'!
errors

	^typeCheckers
		inject: OrderedCollection new
		into: [ :errors :typeChecker |
			errors addAll: typeChecker errors.
			errors ]! !

!ManyMethodsTypeChecker methodsFor: 'errors' stamp: 'HAW 18/Jul/2019, 8:44:56 pm (UTC)'!
errorsAndWarnings

	| list |

	list := self sortedTypeCheckers
		inject: OrderedCollection new
		into: [ :aList :aTypeChecker |
			aList add: aTypeChecker methodReference.
			aList addAll: aTypeChecker errorsAndWarnings.
			aList ].

	^list! !

!ManyMethodsTypeChecker methodsFor: 'errors' stamp: 'HAW 12/Aug/2019, 1:51:06 am (UTC)'!
errorsDetect: aCondition ifNone: noneBlock

	| errors |

	typeCheckers do: [ :typeChecker |
		errors := typeChecker errorsDetect: aCondition ifNone: [ nil ].
		errors ifNotNil: [ ^errors ]].

	^noneBlock value! !

!ManyMethodsTypeChecker methodsFor: 'errors' stamp: 'HAW 18/Jul/2019, 9:17:35 pm (UTC)'!
errorsIsEmpty

	^typeCheckers allSatisfy: [ :aTypeChecker | aTypeChecker errorsIsEmpty ]! !

!ManyMethodsTypeChecker methodsFor: 'errors' stamp: 'HAW 18/Jul/2019, 4:14:24 pm (UTC)'!
errorsSize

	^typeCheckers sum: [ :typeChecker | typeChecker errorsSize ] ifEmpty: [ 0 ]! !

!ManyMethodsTypeChecker methodsFor: 'problems to list' stamp: 'HAW 9/Aug/2019, 1:43:58 pm (UTC)'!
errorsAndWarningsAsMethodReferencesWithProblems: showProblems

	| list |

	list := OrderedCollection new.
	self sortedTypeCheckers do: [ :aTypeChecker |
		(aTypeChecker hasErrorsOrWarnings or: [ showProblems and: [ aTypeChecker hasProblems ]])
			ifTrue: [
				list add: aTypeChecker method.
				list addAll: (aTypeChecker errorsAndWarningsAsMethodReferencesWithProblems: showProblems prefixing: '  ') ]].

	^list! !

!ManyMethodsTypeChecker methodsFor: 'problems to list' stamp: 'HAW 19/Jul/2019, 6:53:10 pm (UTC)'!
errorsAsMethodReferences

	| list |

	list := OrderedCollection new.
	self sortedTypeCheckers do: [ :aTypeChecker |
		aTypeChecker hasErrors ifTrue: [
			list add: aTypeChecker method.
			list addAll: (aTypeChecker errorsAsMethodReferencesPrefixing: '  ')
			"list addAll: aTypeChecker errorsAsMethodReferences"]].

	^list! !

!ManyMethodsTypeChecker methodsFor: 'problems to list' stamp: 'HAW 18/Jul/2019, 9:40:33 pm (UTC)'!
sortedTypeCheckers

	^typeCheckers sorted: [ :leftTypeChecker :rightTypeChecker | leftTypeChecker method <= rightTypeChecker method ]! !

!ManyMethodsTypeChecker methodsFor: 'testing' stamp: 'HAW 12/Aug/2019, 2:09:05 am (UTC)'!
hasErrors

	^typeCheckers anySatisfy: [ :aTypeChecker | aTypeChecker hasErrors ]! !

!ManyMethodsTypeChecker methodsFor: 'testing' stamp: 'HAW 12/Aug/2019, 2:15:29 am (UTC)'!
hasErrorsOrWarnings

	^typeCheckers anySatisfy: [ :aTypeChecker | aTypeChecker hasErrorsOrWarnings ]! !

!ManyMethodsTypeChecker methodsFor: 'testing' stamp: 'HAW 18/Jul/2019, 8:45:24 pm (UTC)'!
hasNoErrorsAndWarnings

	^typeCheckers allSatisfy: [ :aTypeChecker | aTypeChecker hasNoErrorsAndWarnings ]! !

!ManyMethodsTypeChecker methodsFor: 'testing' stamp: 'HAW 9/Aug/2019, 1:54:46 pm (UTC)'!
hasProblems

	^typeCheckers anySatisfy: [ :aTypeChecker | aTypeChecker hasProblems ]! !

!ManyMethodsTypeChecker methodsFor: 'method' stamp: 'HAW 18/Jul/2019, 8:10:31 pm (UTC)'!
methodSelector

	^typeCheckers anyOne methodSelector ! !

!ManyMethodsTypeChecker methodsFor: 'problems' stamp: 'HAW 12/Aug/2019, 2:04:08 am (UTC)'!
problems

	^typeCheckers
		inject: OrderedCollection new
		into: [ :problems :typeChecker |
			problems addAll: typeChecker problems.
			problems ]! !

!ManyMethodsTypeChecker methodsFor: 'problems' stamp: 'HAW 12/Aug/2019, 1:43:49 am (UTC)'!
problemsDetect: aCondition ifNone: noneBlock

	| problem |

	typeCheckers do: [ :typeChecker |
		problem := typeChecker problemsDetect: aCondition ifNone: [ nil ].
		problem ifNotNil: [ ^problem ]].

	^noneBlock value! !

!ManyMethodsTypeChecker methodsFor: 'problems' stamp: 'HAW 9/Aug/2019, 12:32:40 pm (UTC)'!
problemsSize

	^typeCheckers sum: [ :aTypeChecker | aTypeChecker problemsSize ] ifEmpty: [ 0 ]! !

!ManyMethodsTypeChecker methodsFor: 'type checking' stamp: 'HAW 18/Jul/2019, 8:44:31 pm (UTC)'!
value

	typeCheckers := methodsToCheck collect: [:aMethod | aMethod typeCheck ].

	^self! !

!ManyMethodsTypeChecker methodsFor: 'warning' stamp: 'HAW 12/Aug/2019, 1:48:41 am (UTC)'!
warnings

	^typeCheckers
		inject: OrderedCollection new
		into: [ :warnings :typeChecker |
			warnings addAll: typeChecker warnings.
			warnings ]! !

!ManyMethodsTypeChecker methodsFor: 'warning' stamp: 'HAW 12/Aug/2019, 2:06:14 am (UTC)'!
warningsDetect: aCondition ifNone: noneBlock

	| warning |

	typeCheckers do: [ :typeChecker |
		warning := typeChecker warningsDetect: aCondition ifNone: [ nil ].
		warning ifNotNil: [ ^warning ]].

	^noneBlock value! !

!ManyMethodsTypeChecker methodsFor: 'warning' stamp: 'HAW 9/Aug/2019, 12:32:20 pm (UTC)'!
warningsIsEmpty

	^typeCheckers allSatisfy: [ :aTypeChecker | aTypeChecker warningsIsEmpty ]! !

!ManyMethodsTypeChecker methodsFor: 'warning' stamp: 'HAW 18/Jul/2019, 4:14:59 pm (UTC)'!
warningsSize

	^typeCheckers sum: [ :typeChecker | typeChecker warningsSize ] ifEmpty: [ 0 ]! !

!ManyMethodsTypeChecker methodsFor: 'initialization' stamp: 'HAW 18/Jul/2019, 9:54:09 pm (UTC)'!
initializeForAll: aMethodToCheck

	methodsToCheck := aMethodToCheck collect: [ :aMethod | aMethod asMethodReference ]! !

!ManyMethodsTypeChecker class methodsFor: 'instance creation' stamp: 'HAW 9/Aug/2019, 11:26:52 pm (UTC)'!
addMethodsOf: aClass to: methods

	methods
		addAll: aClass theNonMetaClass methodDictionary values;
		addAll: aClass theMetaClass methodDictionary values! !

!ManyMethodsTypeChecker class methodsFor: 'instance creation' stamp: 'HAW 18/Jul/2019, 9:54:18 pm (UTC)'!
forAll: aMethodToCheck

	^self new initializeForAll: aMethodToCheck ! !

!ManyMethodsTypeChecker class methodsFor: 'instance creation' stamp: 'HAW 9/Aug/2019, 11:25:32 pm (UTC)'!
forAllClasses: classes

	| methods |

	methods := OrderedCollection new.
	classes do: [ :aClass | self addMethodsOf: aClass to: methods ].

	^self forAll: methods! !

!ManyMethodsTypeChecker class methodsFor: 'instance creation' stamp: 'HAW 18/Jul/2019, 6:34:23 pm (UTC)'!
forClass: aClass

	^self forAll: aClass theNonMetaClass methodDictionary values, aClass theMetaClass methodDictionary values! !

!MethodTypeChecker methodsFor: 'type cheking - value' stamp: 'HAW 9/Aug/2019, 10:13:02 pm (UTC)'!
typeCheck

	method isPrimitive ifTrue: [ ^self ].
	method isAnnotatingTypes
		ifTrue: [ self typeCheckWhenAnnotatingTypes ]
	 	ifFalse: [ self typeCheckWhenNotAnnotatingTypes ]! !

!MethodTypeChecker methodsFor: 'type cheking - value' stamp: 'HAW 21/Aug/2019, 12:10:22 am (UTC)'!
typeCheckWhenAnnotatingTypes

	(MethodTypeCheckerVisitor for: method collectingErrorsInto: errors warningsInto: warnings andProblemsInto: problems) value
	! !

!MethodTypeChecker methodsFor: 'type cheking - value' stamp: 'HAW 9/Aug/2019, 10:13:02 pm (UTC)'!
typeCheckWhenNotAnnotatingTypes

	problems add: (MethodNotAnnotatingTypesProblem for: method)! !

!MethodTypeChecker methodsFor: 'warning' stamp: 'HAW 18/Jul/2019, 1:48:54 am (UTC)'!
warnings

	^warnings! !

!MethodTypeChecker methodsFor: 'warning' stamp: 'HAW 17/Jul/2019, 11:04:26 pm (UTC)'!
warningsDetect: aCondition ifNone: aNoneBlock

	^warnings detect: aCondition ifNone: aNoneBlock ! !

!MethodTypeChecker methodsFor: 'warning' stamp: 'HAW 17/Jul/2019, 10:47:39 pm (UTC)'!
warningsIsEmpty

	^warnings isEmpty ! !

!MethodTypeChecker methodsFor: 'warning' stamp: 'HAW 17/Jul/2019, 10:58:00 pm (UTC)'!
warningsSize

	^warnings size! !

!MethodTypeChecker methodsFor: 'errors' stamp: 'HAW 17/Jul/2019, 10:49:20 pm (UTC)'!
errors

	^errors! !

!MethodTypeChecker methodsFor: 'errors' stamp: 'HAW 18/Jul/2019, 3:38:03 am (UTC)'!
errorsAndWarnings

	^errors, warnings
	! !

!MethodTypeChecker methodsFor: 'errors' stamp: 'HAW 17/Jul/2019, 10:54:03 pm (UTC)'!
errorsDetect: aCondition ifNone: aNoneBlock

	^errors detect: aCondition ifNone: aNoneBlock ! !

!MethodTypeChecker methodsFor: 'errors' stamp: 'HAW 17/Jul/2019, 10:47:27 pm (UTC)'!
errorsIsEmpty

	^errors isEmpty ! !

!MethodTypeChecker methodsFor: 'errors' stamp: 'HAW 17/Jul/2019, 10:49:14 pm (UTC)'!
errorsSize

	^errors size! !

!MethodTypeChecker methodsFor: 'testing' stamp: 'HAW 18/Jul/2019, 10:33:08 pm (UTC)'!
hasErrors

	^errors notEmpty! !

!MethodTypeChecker methodsFor: 'testing' stamp: 'HAW 18/Jul/2019, 9:47:22 pm (UTC)'!
hasErrorsOrWarnings

	^errors notEmpty or: [ warnings notEmpty ]! !

!MethodTypeChecker methodsFor: 'testing' stamp: 'HAW 18/Jul/2019, 1:43:58 am (UTC)'!
hasNoErrorsAndWarnings

	^errors isEmpty and: [ warnings isEmpty ]! !

!MethodTypeChecker methodsFor: 'testing' stamp: 'HAW 9/Aug/2019, 1:54:57 pm (UTC)'!
hasProblems

	^problems notEmpty ! !

!MethodTypeChecker methodsFor: 'initialization' stamp: 'HAW 9/Aug/2019, 5:44:48 pm (UTC)'!
initializeErrorsWarningsAndProblems

	errors := OrderedCollection new.
	warnings := OrderedCollection new.
	problems := OrderedCollection new.! !

!MethodTypeChecker methodsFor: 'initialization' stamp: 'HAW 18/Jul/2019, 8:35:06 pm (UTC)'!
initializeFor: aMethod

	method := aMethod asMethodReference ! !

!MethodTypeChecker methodsFor: 'method' stamp: 'HAW 18/Jul/2019, 1:49:59 am (UTC)'!
classAndSelector

	^method classAndSelector ! !

!MethodTypeChecker methodsFor: 'method' stamp: 'HAW 18/Jul/2019, 9:18:56 pm (UTC)'!
method

	^method! !

!MethodTypeChecker methodsFor: 'method' stamp: 'HAW 18/Jul/2019, 2:08:15 am (UTC)'!
methodClass

	^method methodClass ! !

!MethodTypeChecker methodsFor: 'method' stamp: 'HAW 18/Jul/2019, 8:05:08 pm (UTC)'!
methodReference

	^method asMethodReference ! !

!MethodTypeChecker methodsFor: 'method' stamp: 'HAW 18/Jul/2019, 2:09:29 am (UTC)'!
methodSelector

	^method selector ! !

!MethodTypeChecker methodsFor: 'problems' stamp: 'HAW 9/Aug/2019, 12:33:33 pm (UTC)'!
problems

	^problems! !

!MethodTypeChecker methodsFor: 'problems' stamp: 'HAW 9/Aug/2019, 12:19:11 pm (UTC)'!
problemsDetect: aCondition ifNone: noneBlock

	^problems detect: aCondition ifNone: noneBlock ! !

!MethodTypeChecker methodsFor: 'problems' stamp: 'HAW 9/Aug/2019, 12:18:42 pm (UTC)'!
problemsSize

	^problems size! !

!MethodTypeChecker methodsFor: 'type checking' stamp: 'HAW 9/Aug/2019, 10:08:42 pm (UTC)'!
value

	self
		initializeErrorsWarningsAndProblems;
		typeCheck.

	^self! !

!MethodTypeChecker methodsFor: 'problems to list' stamp: 'HAW 18/Jul/2019, 9:44:13 pm (UTC)'!
addMethodReferencesOf: aTypeCheckingProblemCollection prefixing: aPrefix to: methodReferencesCollection

	aTypeCheckingProblemCollection do: [ :aTypeCheckingProblem |
		methodReferencesCollection add: (TypeCheckingProblemToMethodReferenceAdapter of: aTypeCheckingProblem prefixing: aPrefix) ].

	^methodReferencesCollection ! !

!MethodTypeChecker methodsFor: 'problems to list' stamp: 'HAW 9/Aug/2019, 1:41:17 pm (UTC)'!
errorsAndWarningsAsMethodReferencesWithProblems: showProblems

	^self errorsAndWarningsAsMethodReferencesWithProblems: showProblems prefixing: ''! !

!MethodTypeChecker methodsFor: 'problems to list' stamp: 'HAW 12/Aug/2019, 1:09:11 am (UTC)'!
errorsAndWarningsAsMethodReferencesWithProblems: showingProblems prefixing: aPrefix

	| listToShow |

	listToShow := self addMethodReferencesOf: errors prefixing: aPrefix to: OrderedCollection new.
	self addMethodReferencesOf: warnings prefixing: aPrefix to: listToShow.
	showingProblems ifTrue: [ self addMethodReferencesOf: problems prefixing: aPrefix to: listToShow ].

	^listToShow! !

!MethodTypeChecker methodsFor: 'problems to list' stamp: 'HAW 18/Jul/2019, 10:28:34 pm (UTC)'!
errorsAsMethodReferences

	^self errorsAsMethodReferencesPrefixing: ''! !

!MethodTypeChecker methodsFor: 'problems to list' stamp: 'HAW 18/Jul/2019, 10:28:59 pm (UTC)'!
errorsAsMethodReferencesPrefixing: aPrefix

	^self addMethodReferencesOf: errors prefixing: aPrefix to: OrderedCollection new! !

!MethodTypeChecker class methodsFor: 'instance creation' stamp: 'HAW 17/Jul/2019, 10:42:35 pm (UTC)'!
for: aMethod

	^self new initializeFor: aMethod ! !

!TypeCheckingProblemToMethodReferenceAdapter methodsFor: 'method reference protocol' stamp: 'HAW 18/Jul/2019, 9:27:36 pm (UTC)'!
actualClass

	^typeCheckingProblem method actualClass! !

!TypeCheckingProblemToMethodReferenceAdapter methodsFor: 'method reference protocol' stamp: 'HAW 18/Jul/2019, 9:27:53 pm (UTC)'!
methodSymbol

	^typeCheckingProblem method methodSymbol ! !

!TypeCheckingProblemToMethodReferenceAdapter methodsFor: 'method reference protocol' stamp: 'HAW 18/Jul/2019, 9:30:18 pm (UTC)'!
sourceCodeRange

	^typeCheckingProblem sourceCodeRange ! !

!TypeCheckingProblemToMethodReferenceAdapter methodsFor: 'printing' stamp: 'HAW 18/Jul/2019, 9:30:58 pm (UTC)'!
displayStringOrText

	^prefix, typeCheckingProblem displayStringOrText! !

!TypeCheckingProblemToMethodReferenceAdapter methodsFor: 'initialization' stamp: 'HAW 18/Jul/2019, 9:27:00 pm (UTC)'!
initializeOf: aTypeCheckingProblem prefixing: aHeader

	typeCheckingProblem := aTypeCheckingProblem.
	prefix := aHeader ! !

!TypeCheckingProblemToMethodReferenceAdapter class methodsFor: 'instance creation' stamp: 'HAW 18/Jul/2019, 9:26:08 pm (UTC)'!
of: aTypeCheckingProblem

	^self of: aTypeCheckingProblem prefixing: ''! !

!TypeCheckingProblemToMethodReferenceAdapter class methodsFor: 'instance creation' stamp: 'HAW 18/Jul/2019, 9:26:37 pm (UTC)'!
of: aTypeCheckingProblem prefixing: aHeader

	^self new initializeOf: aTypeCheckingProblem prefixing: aHeader

! !

!TypeCheckingResult methodsFor: 'printing' stamp: 'HAW 9/Aug/2019, 10:21:16 pm (UTC)'!
displayStringOrText

	^ self problemTypeIdentifierString, ': ', self problemDescription! !

!TypeCheckingResult methodsFor: 'printing' stamp: 'HAW 9/Aug/2019, 10:22:06 pm (UTC)'!
problemDescription

	self subclassResponsibility ! !

!TypeCheckingResult methodsFor: 'printing' stamp: 'HAW 9/Aug/2019, 10:22:03 pm (UTC)'!
problemTypeIdentifierString

	self subclassResponsibility ! !

!TypeCheckingResult methodsFor: 'method' stamp: 'HAW 12/Aug/2019, 2:22:06 am (UTC)'!
method

	self subclassResponsibility ! !

!TypeCheckingResult methodsFor: 'method' stamp: 'HAW 12/Aug/2019, 2:22:50 am (UTC)'!
sourceCodeRange

	self subclassResponsibility ! !

!MethodNotAnnotatingTypesProblem methodsFor: 'printing' stamp: 'HAW 9/Aug/2019, 10:22:17 pm (UTC)'!
problemDescription

	^ 'Method is not annotating types'! !

!MethodNotAnnotatingTypesProblem methodsFor: 'printing' stamp: 'HAW 9/Aug/2019, 10:21:29 pm (UTC)'!
problemTypeIdentifierString

	^ 'Problem'! !

!MethodNotAnnotatingTypesProblem methodsFor: 'initialization' stamp: 'HAW 18/Jul/2019, 8:51:03 pm (UTC)'!
initializeFor: aMethod

	method := aMethod! !

!MethodNotAnnotatingTypesProblem methodsFor: 'method' stamp: 'HAW 18/Jul/2019, 9:31:43 pm (UTC)'!
method

	^method! !

!MethodNotAnnotatingTypesProblem methodsFor: 'method' stamp: 'HAW 18/Jul/2019, 9:31:59 pm (UTC)'!
sourceCodeRange

	^#()! !

!MethodNotAnnotatingTypesProblem class methodsFor: 'instance creation' stamp: 'HAW 18/Jul/2019, 8:50:51 pm (UTC)'!
for: aMethod

	^self new initializeFor: aMethod! !

!TypeCheckingError methodsFor: 'not implemented' stamp: 'HAW 17/Jul/2019, 10:15:25 pm (UTC)'!
notImplemented

	^notImplemented! !

!TypeCheckingError methodsFor: 'not implemented' stamp: 'HAW 17/Jul/2019, 10:33:02 pm (UTC)'!
notImplementedIncludesType: aType

	^notImplemented anySatisfy: [ :aNotImplemented | aNotImplemented actualClass = aType ]! !

!TypeCheckingError methodsFor: 'not implemented' stamp: 'HAW 17/Jul/2019, 10:32:31 pm (UTC)'!
notImplementedSize

	^notImplemented size! !

!TypeCheckingError methodsFor: 'not implemented' stamp: 'HAW 17/Jul/2019, 10:34:41 pm (UTC)'!
notImplementedTypes

	^notImplemented collect: [:aNotImplemented | aNotImplemented actualClass ]! !

!TypeCheckingError methodsFor: 'method' stamp: 'HAW 17/Jul/2019, 9:35:31 pm (UTC)'!
method

	^method! !

!TypeCheckingError methodsFor: 'method' stamp: 'HAW 18/Jul/2019, 3:13:20 am (UTC)'!
sourceCodeRange

	^Array with: (methodNode rangeForNode: messageNode ifAbsent: [^#()])! !

!TypeCheckingError methodsFor: 'printing' stamp: 'HAW 9/Aug/2019, 10:22:30 pm (UTC)'!
problemDescription

	^ self selector identifierPrintString, ' not implemented in ', self notImplementedTypes asCommaStringAnd ! !

!TypeCheckingError methodsFor: 'printing' stamp: 'HAW 9/Aug/2019, 10:21:37 pm (UTC)'!
problemTypeIdentifierString

	^ 'Error'! !

!TypeCheckingError methodsFor: 'initialization' stamp: 'HAW 18/Jul/2019, 3:10:10 am (UTC)'!
initializeOn: aCompiledMethod node: aMessageNode of: aMethodNode notImplemented: aNotImplemented

	method := aCompiledMethod.
	messageNode := aMessageNode.
	methodNode := aMethodNode.
	notImplemented := aNotImplemented ! !

!TypeCheckingError methodsFor: 'receiver/selector' stamp: 'HAW 17/Jul/2019, 9:38:08 pm (UTC)'!
receiver

	^messageNode receiver ! !

!TypeCheckingError methodsFor: 'receiver/selector' stamp: 'HAW 17/Jul/2019, 9:38:39 pm (UTC)'!
selector

	^messageNode selector! !

!TypeCheckingError class methodsFor: 'instance creation' stamp: 'HAW 18/Jul/2019, 3:09:54 am (UTC)'!
on: aCompiledMethod node: aMessageNode of: aMethodNode notImplemented: aNotImplemented

	^self new initializeOn: aCompiledMethod node: aMessageNode of: aMethodNode notImplemented: aNotImplemented

! !

!TypeCheckingIssue methodsFor: 'receiver/selector' stamp: 'HAW 17/Jul/2019, 11:04:47 pm (UTC)'!
receiver

	^messageNode receiver ! !

!TypeCheckingIssue methodsFor: 'receiver/selector' stamp: 'HAW 17/Jul/2019, 11:04:58 pm (UTC)'!
selector

	^messageNode selector ! !

!TypeCheckingIssue methodsFor: 'method' stamp: 'HAW 18/Jul/2019, 9:33:12 pm (UTC)'!
method

	^method! !

!TypeCheckingIssue methodsFor: 'method' stamp: 'HAW 18/Jul/2019, 3:20:18 am (UTC)'!
sourceCodeRange

	^Array with: (methodNode rangeForNode: messageNode ifAbsent: [^#()])! !

!TypeCheckingIssue methodsFor: 'printing' stamp: 'HAW 9/Aug/2019, 10:26:42 pm (UTC)'!
problemDescription

	^self reason! !

!TypeCheckingIssue methodsFor: 'printing' stamp: 'HAW 17/Jul/2019, 11:13:22 pm (UTC)'!
reason

	^reason! !

!TypeCheckingIssue methodsFor: 'initialization' stamp: 'HAW 18/Jul/2019, 3:19:57 am (UTC)'!
initializeOn: aMethod node: aMessageNode of: aMethodNode reason: aReason

	method := aMethod.
	messageNode := aMessageNode.
	methodNode := aMethodNode.
	reason := aReason ! !

!TypeCheckingIssue class methodsFor: 'description' stamp: 'HAW 22/Aug/2019, 12:53:53 am (UTC)'!
canNotDeduceReceiverTypeDueToDescription: aReason

	^'Can not deduce receiver''s type because: ', aReason ! !

!TypeCheckingIssue class methodsFor: 'description' stamp: 'HAW 17/Jul/2019, 11:13:15 pm (UTC)'!
receiverHasNoTypesDescription

	^'Receiver has no types'! !

!TypeCheckingIssue class methodsFor: 'instance creation' stamp: 'HAW 18/Jul/2019, 3:27:46 am (UTC)'!
canNotDeduceReceiverTypeDueTo: aReason on: aCompiledMethod node: aMessageNode of: aMethodNode

	^self on: aCompiledMethod node: aMessageNode of: aMethodNode reason: (self canNotDeduceReceiverTypeDueToDescription: aReason)! !

!TypeCheckingIssue class methodsFor: 'instance creation' stamp: 'HAW 18/Jul/2019, 3:18:56 am (UTC)'!
forReceiverWithNoTypesOn: aMethod node: aMessageNode of: methodNode

	^self on: aMethod node: aMessageNode of: methodNode reason: self receiverHasNoTypesDescription! !

!TypeCheckingIssue class methodsFor: 'instance creation' stamp: 'HAW 18/Jul/2019, 3:19:45 am (UTC)'!
on: aMethod node: aMessageNode of: aMethodNode reason: aReason

	^self new initializeOn: aMethod node: aMessageNode of: aMethodNode reason: aReason

! !

!TypeCheckingProblem methodsFor: 'printing' stamp: 'HAW 9/Aug/2019, 10:21:45 pm (UTC)'!
problemTypeIdentifierString

	^ 'Problem'! !

!TypeCheckingWarning methodsFor: 'printing' stamp: 'HAW 9/Aug/2019, 10:21:52 pm (UTC)'!
problemTypeIdentifierString

	^ 'Warning'! !

!TypeCheckerTestMethods methodsFor: 'other methods' stamp: 'HAW 10/Aug/2019, 4:17:03 pm (UTC)'!
cascadeMessageSend

	self
		odd;
		printString! !

!TypeCheckerTestMethods methodsFor: 'other methods' stamp: 'HAW 10/Aug/2019, 4:29:24 pm (UTC)'!
cascadeMessageSendWithTypeCast

	| temp1 |

	temp1 := nil.
	temp1 := 1.

	temp1
		printString;
		ifNotNil: [ temp1 + 1 ]
	! !

!TypeCheckerTestMethods methodsFor: 'other methods' stamp: 'HAW 18/Jul/2019, 6:21:38 pm (UTC)'!
emptyMethod

	! !

!TypeCheckerTestMethods methodsFor: 'other methods' stamp: 'HAW 22/Aug/2019, 7:47:39 pm (UTC)'!
ifTrueCascadeSend

	^true
		ifTrue: [ 1 + 1 ];
		yourself
! !

!TypeCheckerTestMethods methodsFor: 'other methods' stamp: 'HAW 22/Aug/2019, 9:50:52 pm (UTC)'!
messageSendAsConditionOfIfTrueWithCascadeSend

	^true not
		ifTrue: [ 1 + 1 ];
		yourself
! !

!TypeCheckerTestMethods methodsFor: 'other methods' stamp: 'HAW 19/Jul/2019, 8:44:19 pm (UTC)'!
methodNotAnnotatingTypes

	'something' size! !

!TypeCheckerTestMethods methodsFor: 'other methods' stamp: 'HAW 18/Jul/2019, 6:21:38 pm (UTC)'!
methodWithNoReturnTypes

	self methodWithNoReturnTypes printString! !

!TypeCheckerTestMethods methodsFor: 'other methods' stamp: 'HAW 18/Jul/2019, 6:21:38 pm (UTC)'!
methodWithReceiverWithNoTypes

	| temp1 |

	false ifTrue: [
		temp1 := 1.
		temp1 date ].

	! !

!TypeCheckerTestMethods methodsFor: 'other methods' stamp: 'HAW 18/Jul/2019, 6:21:38 pm (UTC)'!
methodWithoutTypeErrors

	1 + 1! !

!TypeCheckerTestMethods methodsFor: 'other methods' stamp: 'HAW 9/Aug/2019, 2:47:55 pm (UTC)'!
returnParameter: anObject

	^anObject ! !

!TypeCheckerTestMethods methodsFor: 'other methods' stamp: 'HAW 21/Aug/2019, 10:17:41 pm (UTC)'!
returnParameter2: anObject

	^anObject ! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 22/Aug/2019, 2:35:58 am (UTC)'!
andWithoutMessageAsReceiver

	| temp1 |

	temp1 := true.

	^temp1 and: [ temp1 ]! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 30/Jul/2019, 5:37:10 pm (UTC)'!
comparingForNilWithIfTrueIfFalse

	| temp1 |

	temp1 := 1.
	temp1 := nil.
	temp1 == nil ifTrue: [] ifFalse: [ temp1 + 1] ! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 30/Jul/2019, 5:36:07 pm (UTC)'!
comparingForNilWithIfTrueIfFalseWhenNilFiltersOtherTypes

	| temp1 |

	temp1 := 1.
	temp1 := nil.
	temp1 == nil ifTrue: [ temp1 subclasses ] ifFalse: [ temp1 + 1] ! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 30/Jul/2019, 5:54:13 pm (UTC)'!
comparingForNilWithIfTrueIfFalseWhenNilKeepsUndefinedObject

	| temp1 |

	temp1 := 1.
	temp1 == nil ifTrue: [ temp1 * 1 ] ifFalse: [ temp1 + 1] ! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 6:56:43 pm (UTC)'!
equalsNilIfFalse

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	temp1 = nil ifFalse: [ temp1 + 1 ] ! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 7:03:52 pm (UTC)'!
equalsNilIfFalseIfTrue

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	temp1 = nil ifFalse: [ temp1 + 1 ] ifTrue: [ temp1 subclasses ] ! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 6:53:15 pm (UTC)'!
equalsNilIfTrue

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	temp1 = nil ifTrue: [ temp1 subclasses ] ! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 6:50:09 pm (UTC)'!
equalsNilIfTrueIfFalse

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	temp1 = nil ifTrue: [ temp1 subclasses ] ifFalse: [ temp1 + 1 ] ! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 7:02:11 pm (UTC)'!
identicalToNilIfFalse

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	temp1 == nil ifFalse: [ temp1 + 1 ] ! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 7:05:19 pm (UTC)'!
identicalToNilIfFalseIfTrue

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	temp1 == nil ifFalse: [ temp1 + 1 ] ifTrue: [ temp1 subclasses ] ! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 6:54:49 pm (UTC)'!
identicalToNilIfTrue

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	temp1 == nil ifTrue: [ temp1 subclasses ] ! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 30/Jul/2019, 6:49:21 pm (UTC)'!
ifNilCheck

	| temp1 |

	temp1 := 1.
	temp1 := nil.
	temp1 ifNil: [ temp1 subclasses ].! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 6:38:59 pm (UTC)'!
ifNilIfNotNil

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	temp1 ifNil: [ temp1 subclasses ] ifNotNil: [ temp1 + 1 ].
! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 19/Aug/2019, 5:21:30 pm (UTC)'!
ifNilWithReturn

	| temp1 |

	temp1 := nil.
	temp1 := 1.

	temp1 ifNil: [ ^self ].
	temp1 + 1! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 14/Aug/2019, 3:50:58 pm (UTC)'!
ifNotNilCheck

	| temp1 |

	temp1 := nil.
	temp1 := 1.

	temp1 ifNotNil: [ temp1 +1 ]! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 20/Jul/2019, 10:10:08 pm (UTC)'!
ifNotNilCheckAccesingOtherObject

	| temp1 temp2 |

	temp1 := nil.
	temp2 := nil.
	temp1 ifNotNil: [ temp2 +1 ].! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 9/Aug/2019, 2:54:40 pm (UTC)'!
ifNotNilCheckWithArgument

	nil ifNotNil: [ :one |  one + 2 ].! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 6:48:44 pm (UTC)'!
ifNotNilIfNil

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	temp1 ifNotNil: [ temp1 + 1 ] ifNil: [ temp1 subclasses ] ! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 9/Aug/2019, 2:47:55 pm (UTC)'!
ifNotNilWithMessageSend

	(self returnParameter: 1) ifNotNil: [ (self returnParameter: 1) + 1 ]
	! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 9/Aug/2019, 6:40:12 pm (UTC)'!
ifNotNilWithoutBlock

	| temp1 |

	temp1 := nil.
	temp1 := 1.

	temp1 ifNotNil: temp1 + 1! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 22/Aug/2019, 7:20:36 pm (UTC)'!
ifNotNilifNotNil: value

	"
	self new ifNotNilifNotNil: nil; ifNotNilifNotNil: self new
	"

	self returnParameter2: nil.
	value ifNotNil: [ :w | (w returnParameter2: 1) ifNotNil: [ :c | c + 1 ]] ! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 7:32:12 pm (UTC)'!
isNilCondition

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	temp1 isNil ifTrue: [ temp1 subclasses ] ifFalse: [ temp1 + 1 ].
	temp1 isNil ifFalse: [ temp1 + 1 ] ifTrue: [ temp1 subclasses ].
	temp1 isNil ifTrue: [ temp1 subclasses ].
	temp1 isNil ifFalse: [ temp1 + 1 ].
! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 22/Aug/2019, 2:18:16 am (UTC)'!
isNilOr

	| temp1 |

	temp1 := nil.
	temp1 := 1.

	^temp1 isNil or: [ temp1 odd ]! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 6:30:32 pm (UTC)'!
nestedIfNilCheck

	| temp1 temp2 |

	temp1 := 1.
	temp1 := nil.
	temp2 := 2.
	temp2 := nil.
	temp1 ifNil: [
		temp2 ifNil: [
			temp1 subclasses.
			temp2 subclasses ]].! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 6:35:01 pm (UTC)'!
nestedIfNilCheckErrorsWhenOutsideOfRightIfNil

	| temp1 temp2 |

	temp1 := 1.
	temp1 := nil.
	temp2 := 2.
	temp2 := nil.
	temp1 ifNil: [
		temp2 ifNil: [ ].
		temp2 subclasses ].! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 30/Jul/2019, 6:19:13 pm (UTC)'!
nestedIfNotNilCheck

	| temp1 temp2 |

	temp1 := nil.
	temp1 := 1.
	temp2 := nil.
	temp2 := 2.
	temp1 ifNotNil: [
		temp2 ifNotNil: [
			temp1 +1.
			temp2 + 1 ]].! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 30/Jul/2019, 6:20:24 pm (UTC)'!
nestedIfNotNilCheckErrorsWhenOutsideOfRightIfNotNil

	| temp1 temp2 |

	temp1 := nil.
	temp1 := 1.
	temp2 := nil.
	temp2 := 2.
	temp1 ifNotNil: [
		temp2 ifNotNil: [ ].
		temp2 * 1 ].! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 4/Aug/2019, 2:27:41 am (UTC)'!
nestedRejects

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	temp1 := 'hello'.

	temp1 ifNotNil: [ (temp1 isKindOf: SmallInteger) ifFalse: [ temp1 first ]].! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 7:13:27 pm (UTC)'!
nilEqualsToIfTrueIfFalseOrIfFalseIfTrue

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	nil = temp1 ifTrue: [ temp1 subclasses ] ifFalse: [ temp1 + 1 ].
	nil = temp1 ifFalse: [ temp1 + 1 ] ifTrue: [ temp1 subclasses ] ! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 7:13:59 pm (UTC)'!
nilEqualsToIfTrueOrIfFalse

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	nil = temp1 ifTrue: [ temp1 subclasses ].
	nil = temp1 ifFalse: [ temp1 + 1 ]! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 7:17:42 pm (UTC)'!
nilIdenticalTo

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	nil == temp1 ifTrue: [ temp1 subclasses ] ifFalse: [ temp1 + 1 ].
	nil == temp1 ifFalse: [ temp1 + 1 ]! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 21/Aug/2019, 2:13:05 am (UTC)'!
nilNotEqualOrIdenticalIdenticalTo

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	nil ~~ temp1 ifTrue: [ temp1 + 1 ] ifFalse: [ temp1 subclasses ].
	nil ~= temp1 ifTrue: [ temp1 + 1 ] ifFalse: [ temp1 subclasses ].! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 7:21:12 pm (UTC)'!
notEqualToNil

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	temp1 ~= nil ifTrue: [ temp1 + 1 ] ifFalse: [ temp1 subclasses ].
	temp1 ~= nil ifFalse: [ temp1 subclasses ] ifTrue: [ temp1 + 1 ].
	temp1 ~= nil ifTrue: [ temp1 + 1 ].
	temp1 ~= nil ifFalse: [ temp1 subclasses ] ! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 7:28:15 pm (UTC)'!
notIdenticalToNil

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	temp1 ~~ nil ifTrue: [ temp1 + 1 ] ifFalse: [ temp1 subclasses ].
	temp1 ~~ nil ifFalse: [ temp1 subclasses ] ifTrue: [ temp1 + 1 ].
	temp1 ~~ nil ifTrue: [ temp1 + 1 ].
	temp1 ~~ nil ifFalse: [ temp1 subclasses ] ! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 9/Aug/2019, 10:41:53 pm (UTC)'!
notNilAnd

	| temp1 |

	temp1 := nil.
	temp1 := 1.

	^temp1 notNil and: [ temp1 odd ]! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 22/Aug/2019, 2:13:23 am (UTC)'!
notNilAndIfTrue

	| temp1 temp2 |

	temp1 := nil.
	temp1 := 1.
	temp2 := nil.
	temp2 := 1.

	^(temp1 notNil and: [ temp2 notNil ]) ifTrue: [ temp1 odd. temp2 odd ]! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 2/Aug/2019, 8:03:12 pm (UTC)'!
notNilCondition

	| temp1  |

	temp1 := 1.
	temp1 := nil.
	temp1 notNil ifTrue: [ temp1 + 1 ] ifFalse: [ temp1 subclasses ].
	temp1 notNil ifFalse: [ temp1 subclasses ] ifTrue: [ temp1 + 1 ].
	temp1 notNil ifTrue: [ temp1 + 1 ].
	temp1 notNil ifFalse: [ temp1 subclasses ]! !

!TypeCheckerTestMethods methodsFor: 'nil check' stamp: 'HAW 22/Aug/2019, 2:36:35 am (UTC)'!
orWithoutMessageAsReceiver

	| temp1 |

	temp1 := true.

	^temp1 or: [ temp1 ]! !

!TypeCheckerTestMethods methodsFor: 'casting' stamp: 'HAW 9/Aug/2019, 6:06:06 pm (UTC)'!
castWithBlockInRejectBlock

	nil ifNotNil: [ :temp1 | [ temp1 mod: 5 ] value ]! !

!TypeCheckerTestMethods methodsFor: 'casting' stamp: 'HAW 5/Aug/2019, 8:29:32 pm (UTC)'!
isKindOfKeepsSubtypes

	| temp1  |

	temp1 := 1.
	temp1 := OrderedCollection new.
	temp1 := LinkedList new.

	(temp1 isKindOf: Collection) ifTrue: [ temp1 addLast:1 ].! !

!TypeCheckerTestMethods methodsFor: 'casting' stamp: 'HAW 22/Aug/2019, 1:54:20 am (UTC)'!
orCheck

	| temp1  |

	temp1 := 1.
	temp1 := 1/3.
	temp1 := Date today.

	(temp1 isInteger or: [ temp1 isFraction ]) ifTrue: [ temp1 odd ] ifFalse: [ temp1 year ].


! !

!TypeCheckerTestMethods methodsFor: 'casting' stamp: 'HAW 2/Aug/2019, 9:46:49 pm (UTC)'!
typeCastToWithEqualOrIdenticalTo

	| temp1  |

	temp1 := 'hello'.
	temp1 := 1.

	SmallInteger = temp1 class ifTrue: [ temp1 + 1 ] ifFalse: [ temp1 first ].
	SmallInteger = temp1 class ifFalse: [ temp1 first ] ifTrue: [ temp1 + 1 ].
	SmallInteger = temp1 class ifTrue: [ temp1 + 1 ].
	SmallInteger = temp1 class ifFalse: [ temp1 first ].

	SmallInteger == temp1 class ifTrue: [ temp1 + 1 ] ifFalse: [ temp1 first ].
	SmallInteger == temp1 class ifFalse: [ temp1 first ] ifTrue: [ temp1 + 1 ].
	SmallInteger == temp1 class ifTrue: [ temp1 + 1 ].
	SmallInteger == temp1 class ifFalse: [ temp1 first ].
! !

!TypeCheckerTestMethods methodsFor: 'casting' stamp: 'HAW 2/Aug/2019, 9:54:13 pm (UTC)'!
typeCastToWithNotEqualOrNotIdenticalTo

	| temp1  |

	temp1 := 'hello'.
	temp1 := 1.

	SmallInteger ~= temp1 class ifTrue: [ temp1 first ] ifFalse: [ temp1 + 1 ].
	SmallInteger ~= temp1 class ifFalse: [ temp1 + 1 ] ifTrue: [ temp1 first ].
	SmallInteger ~= temp1 class ifTrue: [ temp1 first ].
	SmallInteger ~= temp1 class ifFalse: [ temp1 + 1 ].

	SmallInteger ~~ temp1 class ifTrue: [ temp1 first ] ifFalse: [ temp1 + 1 ].
	SmallInteger ~~ temp1 class ifFalse: [ temp1 + 1 ] ifTrue: [ temp1 first ].
	SmallInteger ~~ temp1 class ifTrue: [ temp1 first ].
	SmallInteger ~~ temp1 class ifFalse: [ temp1 + 1 ].
! !

!TypeCheckerTestMethods methodsFor: 'casting' stamp: 'HAW 3/Aug/2019, 1:08:33 pm (UTC)'!
typeCastUsingIsKindOf

	| temp1  |

	temp1 := 'hello'.
	temp1 := 1.

	(temp1 isKindOf: SmallInteger) ifTrue: [ temp1 + 1 ] ifFalse: [ temp1 first ].
	(temp1 isKindOf: SmallInteger) ifFalse: [ temp1 first ] ifTrue: [ temp1 + 1 ].
	(temp1 isKindOf: SmallInteger) ifTrue: [ temp1 + 1 ].
	(temp1 isKindOf: SmallInteger) ifFalse: [ temp1 first ].

	! !

!TypeCheckerTestMethods methodsFor: 'casting' stamp: 'HAW 2/Aug/2019, 9:45:30 pm (UTC)'!
typeCastWithEqualOrIdenticalTo

	| temp1  |

	temp1 := 'hello'.
	temp1 := 1.

	temp1 class = SmallInteger ifTrue: [ temp1 + 1 ] ifFalse: [ temp1 first ].
	temp1 class = SmallInteger ifFalse: [ temp1 first ] ifTrue: [ temp1 + 1 ].
	temp1 class = SmallInteger ifTrue: [ temp1 + 1 ].
	temp1 class = SmallInteger ifFalse: [ temp1 first ].

	temp1 class == SmallInteger ifTrue: [ temp1 + 1 ] ifFalse: [ temp1 first ].
	temp1 class == SmallInteger ifFalse: [ temp1 first ] ifTrue: [ temp1 + 1 ].
	temp1 class == SmallInteger ifTrue: [ temp1 + 1 ].
	temp1 class == SmallInteger ifFalse: [ temp1 first ].
! !

!TypeCheckerTestMethods methodsFor: 'casting' stamp: 'HAW 2/Aug/2019, 9:44:52 pm (UTC)'!
typeCastWithNotEqualOrNotIdenticalTo

	| temp1  |

	temp1 := 'hello'.
	temp1 := 1.

	temp1 class ~= SmallInteger ifTrue: [ temp1 first ] ifFalse: [ temp1 + 1 ].
	temp1 class ~= SmallInteger ifFalse: [ temp1 + 1  ] ifTrue: [ temp1 first ].
	temp1 class ~= SmallInteger ifTrue: [ temp1 first ].
	temp1 class ~= SmallInteger ifFalse: [ temp1 + 1 ].

	temp1 class ~~ SmallInteger ifTrue: [ temp1 first ] ifFalse: [ temp1 + 1 ].
	temp1 class ~~ SmallInteger ifFalse: [ temp1 + 1  ] ifTrue: [ temp1 first ].
	temp1 class ~~ SmallInteger ifTrue: [ temp1 first ].
	temp1 class ~~ SmallInteger ifFalse: [ temp1 + 1 ].
! !

!TypeCheckerTestMethods methodsFor: 'casting' stamp: 'HAW 20/Aug/2019, 10:32:37 pm (UTC)'!
typeCastWithReturnOnIfFalse

	| temp1  |

	temp1 := 'hello'.
	temp1 := 1.

	SmallInteger = temp1 class ifFalse: [^self ].
	temp1 odd ! !

!TypeCheckerTestMethods methodsFor: 'casting' stamp: 'HAW 20/Aug/2019, 10:30:53 pm (UTC)'!
typeCastWithReturnOnIfTrue

	| temp1  |

	temp1 := 'hello'.
	temp1 := 1.

	SmallInteger = temp1 class ifTrue: [^self ].
	temp1 first ! !

!TypeCheckerTestMethods methodsFor: 'casting' stamp: 'HAW 3/Aug/2019, 1:27:16 pm (UTC)'!
typeCheckMessage

	| temp1  |

	temp1 := Morph new.
	temp1 := PluggableMorph new.

	temp1 hasModel ifTrue: [ temp1 model ].
	! !

!TypeCheckerTestMethods methodsFor: 'casting' stamp: 'HAW 3/Aug/2019, 6:50:18 pm (UTC)'!
typeCheckMessageNestedInsideIfNotNil

	| temp1  |

	temp1 := nil.
	temp1 := Morph new.
	temp1 := PluggableMorph new.

	temp1 ifNotNil: [ temp1 hasModel ifTrue: [ temp1 model ]]
	! !

!TypeCheckerTestMethods methodsFor: 'casting' stamp: 'HAW 20/Aug/2019, 9:36:11 pm (UTC)'!
typeCheckMessageWithFalse_True_False_InSubclasses

	| temp1  |

	temp1 := 1.
	temp1 := OrderedCollection new.
	temp1 := Color new.

	temp1 isCollection
		ifTrue: [ temp1 add: 1 ]
		ifFalse: [ temp1 isNumber
			ifTrue: [ temp1 + 1 ]
			ifFalse: [ temp1 alpha ]]! !

!TypeCheckerTestMethods methodsFor: 'casting' stamp: 'HAW 20/Aug/2019, 7:13:51 pm (UTC)'!
typeCheckMessageWithFalseInSubclass

	| temp1  |

	temp1 := OrderedCollection new.
	temp1 := Color new.

	temp1 isCollection ifTrue: [ temp1 add: 1 ] ifFalse: [ temp1 alpha ]! !

!TypeCheckerTestMethods methodsFor: 'casting' stamp: 'HAW 20/Aug/2019, 9:46:19 pm (UTC)'!
typeCheckMessageWithReturnOnIfFalse

	| temp1  |

	temp1 := OrderedCollection new.
	temp1 := 1.

	temp1 isNumber ifFalse: [ ^self ].
	temp1 odd! !

!TypeCheckerTestMethods methodsFor: 'casting' stamp: 'HAW 20/Aug/2019, 9:45:01 pm (UTC)'!
typeCheckMessageWithReturnOnIfTrue

	| temp1  |

	temp1 := OrderedCollection new.
	temp1 := Color new.

	temp1 isCollection ifTrue: [ ^self ].
	temp1 alpha! !

!TypeCheckerTestMethods methodsFor: 'methods with errors' stamp: 'HAW 30/Jul/2019, 7:35:46 pm (UTC)'!
methodWithManyTypeErrors

	1 date.
	'hello' factorial! !

!TypeCheckerTestMethods methodsFor: 'methods with errors' stamp: 'HAW 18/Jul/2019, 6:21:38 pm (UTC)'!
methodWithTypeError

	1 date! !

!TypeCheckerTestMethods methodsFor: 'methods with errors' stamp: 'HAW 18/Jul/2019, 6:21:38 pm (UTC)'!
methodWithTypeErrorWithManyNotImplemented

	| temp1 |

	temp1 := 1.
	temp1 := 'hello'.
	false ifTrue: [ temp1 date ]! !

!TypeCheckerTestMethods methodsFor: 'methods with warnings' stamp: 'HAW 18/Jul/2019, 6:21:38 pm (UTC)'!
methodWithWarningForError

	1 date first! !

!TypeCheckerTestMethods class methodsFor: 'as yet unclassified' stamp: 'HAW 18/Jul/2019, 6:26:30 pm (UTC)'!
classMethodWithTypeError

	1 date! !

!TypeCheckerDragon methodsFor: 'type checking' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
value

	self subclassResponsibility! !

!TypeCheckerDragon methodsFor: 'errors' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
errors

	self subclassResponsibility! !

!TypeCheckerDragon methodsFor: 'errors' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
errorsDetect: aCondition ifNone: aNoneBlock

	^self errors detect: aCondition ifNone: aNoneBlock! !

!TypeCheckerDragon methodsFor: 'errors' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
errorsIsEmpty

	^self errors isEmpty! !

!TypeCheckerDragon methodsFor: 'errors' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
errorsSize

	^self errors size! !

!TypeCheckerDragon methodsFor: 'errors' stamp: 'HAW 30/Dec/2026, 9:10:36 pm (UTC)'!
hasErrors

	^self errors notEmpty! !

!TypeCheckerDragon methodsFor: 'warnings' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
warnings

	self subclassResponsibility! !

!TypeCheckerDragon methodsFor: 'warnings' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
warningsDetect: aCondition ifNone: aNoneBlock

	^self warnings detect: aCondition ifNone: aNoneBlock! !

!TypeCheckerDragon methodsFor: 'warnings' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
warningsIsEmpty

	^self warnings isEmpty! !

!TypeCheckerDragon methodsFor: 'warnings' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
warningsSize

	^self warnings size! !

!TypeCheckerDragon methodsFor: 'alerts' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
alerts

	self subclassResponsibility! !

!TypeCheckerDragon methodsFor: 'alerts' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
alertsDetect: aCondition ifNone: aNoneBlock

	^self alerts detect: aCondition ifNone: aNoneBlock! !

!TypeCheckerDragon methodsFor: 'alerts' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
alertsSize

	^self alerts size! !

!TypeCheckerDragon methodsFor: 'alerts' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
hasAlerts

	^self alerts notEmpty! !

!TypeCheckerDragon methodsFor: 'testing' stamp: 'HAW 30/Dec/2026, 9:10:36 pm (UTC)'!
hasErrorsOrWarnings

	^self hasErrors or: [ self warnings notEmpty ]! !

!TypeCheckerDragon methodsFor: 'testing' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
hasNoErrorsAndWarnings

	^self hasErrorsOrWarnings not! !

!ManyMethodsTypeCheckerDragon methodsFor: 'initialization' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
initializeForAll: aCollectionOfMethods

	methodsToCheck := aCollectionOfMethods collect: [ :aMethod | aMethod asMethodReference ].
	typeCheckers := #()! !

!ManyMethodsTypeCheckerDragon methodsFor: 'type checking' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
value

	typeCheckers := methodsToCheck collect: [ :aMethodReference |
		(MethodTypeCheckerDragon for: aMethodReference compiledMethod) value ].

	^self! !

!ManyMethodsTypeCheckerDragon methodsFor: 'errors' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
errors

	^self issuesThatEachTypeCheckerAnswersTo: [ :aTypeChecker | aTypeChecker errors ]! !

!ManyMethodsTypeCheckerDragon methodsFor: 'warnings' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
warnings

	^self issuesThatEachTypeCheckerAnswersTo: [ :aTypeChecker | aTypeChecker warnings ]! !

!ManyMethodsTypeCheckerDragon methodsFor: 'issues - private' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
issuesThatEachTypeCheckerAnswersTo: aBlock

	^typeCheckers
		inject: OrderedCollection new
		into: [ :issues :aTypeChecker | issues addAll: (aBlock value: aTypeChecker); yourself ]! !

!ManyMethodsTypeCheckerDragon methodsFor: 'alerts' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
alerts

	^self issuesThatEachTypeCheckerAnswersTo: [ :aTypeChecker | aTypeChecker alerts ]! !

!ManyMethodsTypeCheckerDragon methodsFor: 'issues as method references' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
errorsAndWarningsAsMethodReferencesWithAlerts: anAlertShouldBeListed

	| listed |

	listed := OrderedCollection new.
	self sortedTypeCheckers do: [ :aTypeChecker | | issuesListed |
		issuesListed := aTypeChecker
			errorsAndWarningsAsMethodReferencesWithAlerts: anAlertShouldBeListed
			prefixing: '  '.
		issuesListed ifNotEmpty: [
			listed
				add: aTypeChecker methodReference;
				addAll: issuesListed ] ].

	^listed! !

!ManyMethodsTypeCheckerDragon methodsFor: 'issues as method references' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
sortedTypeCheckers

	^typeCheckers sorted: [ :aTypeChecker :anotherTypeChecker |
		aTypeChecker methodReference <= anotherTypeChecker methodReference ]! !

!ManyMethodsTypeCheckerDragon class methodsFor: 'instance creation' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
forAll: aCollectionOfMethods

	^self new initializeForAll: aCollectionOfMethods! !

!ManyMethodsTypeCheckerDragon class methodsFor: 'instance creation' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
forAllClasses: aCollectionOfClasses

	^self forAll: (aCollectionOfClasses
		inject: OrderedCollection new
		into: [ :methods :aClass | methods addAll: (self methodsOf: aClass); yourself ])! !

!ManyMethodsTypeCheckerDragon class methodsFor: 'instance creation' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
forClass: aClass

	^self forAll: (self methodsOf: aClass)! !

!ManyMethodsTypeCheckerDragon class methodsFor: 'instance creation - private' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
methodsOf: aClass

	^aClass theNonMetaClass methodDictionary values, aClass theMetaClass methodDictionary values! !

!MethodTypeCheckerDragon methodsFor: 'initialization' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
initializeFor: aCompiledMethod

	compiledMethod := aCompiledMethod.
	issues := OrderedCollection new! !

!MethodTypeCheckerDragon methodsFor: 'type checking' stamp: 'HAW 30/Dec/2026, 7:41:20 pm (UTC)'!
value

	issues := OrderedCollection new.
	compiledMethod isPrimitive ifFalse: [ self typeCheck ].

	^self! !

!MethodTypeCheckerDragon methodsFor: 'issues' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
alerts

	^issues select: [ :anIssue | anIssue isAlert ]! !

!MethodTypeCheckerDragon methodsFor: 'issues' stamp: 'HAW 30/Dec/2026, 7:38:16 pm (UTC)'!
errors

	^issues select: [ :anIssue | anIssue isError ]! !

!MethodTypeCheckerDragon methodsFor: 'issues' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
hasIssues

	^issues notEmpty! !

!MethodTypeCheckerDragon methodsFor: 'issues' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
issues

	^issues copy! !

!MethodTypeCheckerDragon methodsFor: 'issues' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
warnings

	^issues select: [ :anIssue | anIssue isWarning ]! !

!MethodTypeCheckerDragon methodsFor: 'method' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
classAndSelector

	^compiledMethod classAndSelector! !

!MethodTypeCheckerDragon methodsFor: 'method' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
method

	^compiledMethod! !

!MethodTypeCheckerDragon methodsFor: 'method' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
methodClass

	^compiledMethod methodClass! !

!MethodTypeCheckerDragon methodsFor: 'method' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
methodReference

	^compiledMethod asMethodReference! !

!MethodTypeCheckerDragon methodsFor: 'method' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
methodSelector

	^compiledMethod selector! !

!MethodTypeCheckerDragon methodsFor: 'type checking - private' stamp: 'HAW 30/Dec/2026, 7:38:16 pm (UTC)'!
typeCheck

	compiledMethod isAnnotatingTypes
		ifTrue: [ self typeCheckWhenAnnotatingTypes ]
		ifFalse: [ self typeCheckWhenNotAnnotatingTypes ]! !

!MethodTypeCheckerDragon methodsFor: 'type checking - private' stamp: 'HAW 30/Dec/2026, 7:38:16 pm (UTC)'!
typeCheckWhenAnnotatingTypes

	(TypeCheckerDragonMethodVisitor for: compiledMethod collectingIssuesInto: issues) value! !

!MethodTypeCheckerDragon methodsFor: 'type checking - private' stamp: 'HAW 30/Dec/2026, 7:38:16 pm (UTC)'!
typeCheckWhenNotAnnotatingTypes

	issues add: (MethodNotAnnotatingTypesIssue for: compiledMethod)! !

!MethodTypeCheckerDragon methodsFor: 'issues as method references' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
errorsAndWarningsAsMethodReferencesWithAlerts: anAlertShouldBeListed

	^self errorsAndWarningsAsMethodReferencesWithAlerts: anAlertShouldBeListed prefixing: ''! !

!MethodTypeCheckerDragon methodsFor: 'issues as method references' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
errorsAndWarningsAsMethodReferencesWithAlerts: anAlertShouldBeListed prefixing: aPrefix

	| issuesToList |

	issuesToList := anAlertShouldBeListed
		ifTrue: [ self errors, self warnings, self alerts ]
		ifFalse: [ self errors, self warnings ].

	^issuesToList collect: [ :anIssue | TypeCheckingProblemToMethodReferenceAdapter of: anIssue prefixing: aPrefix ]! !

!MethodTypeCheckerDragon class methodsFor: 'instance creation' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
for: aCompiledMethod

	^self new initializeFor: aCompiledMethod! !

!TypeCheckingDragonIssue methodsFor: 'method' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
compiledMethod

	^compiledMethod! !

!TypeCheckingDragonIssue methodsFor: 'method' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
methodReference

	^compiledMethod asMethodReference! !

!TypeCheckingDragonIssue methodsFor: 'printing' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
displayStringOrText

	^self problemTypeIdentifierString, ': ', self problemDescription! !

!TypeCheckingDragonIssue methodsFor: 'printing' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
problemDescription

	self subclassResponsibility! !

!TypeCheckingDragonIssue methodsFor: 'printing' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
problemTypeIdentifierString

	self subclassResponsibility! !

!TypeCheckingDragonIssue methodsFor: 'testing' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
isAlert

	^false! !

!TypeCheckingDragonIssue methodsFor: 'testing' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
isError

	^false! !

!TypeCheckingDragonIssue methodsFor: 'testing' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
isWarning

	^false! !

!MethodNotAnnotatingTypesIssue methodsFor: 'initialization' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
initializeFor: aCompiledMethod

	compiledMethod := aCompiledMethod! !

!MethodNotAnnotatingTypesIssue methodsFor: 'printing' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
problemDescription

	^self class problemDescription! !

!MethodNotAnnotatingTypesIssue methodsFor: 'printing' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
problemTypeIdentifierString

	^'Alert'! !

!MethodNotAnnotatingTypesIssue methodsFor: 'testing' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
isAlert

	^true! !

!MethodNotAnnotatingTypesIssue methodsFor: 'source code' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
sourceCodeRange

	^#()! !

!MethodNotAnnotatingTypesIssue class methodsFor: 'instance creation' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
for: aCompiledMethod

	^self new initializeFor: aCompiledMethod! !

!MethodNotAnnotatingTypesIssue class methodsFor: 'descriptions' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
problemDescription

	^'Method is not annotating types'! !

!TypeCheckingDragonMessageSendIssue methodsFor: 'receiver/selector' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
receiver

	^messageNode receiverOrCascadeReceiver! !

!TypeCheckingDragonMessageSendIssue methodsFor: 'receiver/selector' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
selector

	^messageNode selector! !

!TypeCheckingDragonMessageSendIssue methodsFor: 'source code' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
sourceCodeRange

	^Array with: (methodNode rangeForNode: messageNode ifAbsent: [ ^#() ])! !

!TypeCheckingDragonMessageSendIssue class methodsFor: 'descriptions' stamp: 'HAW 30/Dec/2026, 9:34:48 pm (UTC)'!
canNotDeduceReceiverTypeDueToDescription: aReasonDescription

	^'Can not deduce receiver''s type because: ', aReasonDescription! !

!TypeCheckingDragonError methodsFor: 'initialization' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
initializeOn: aCompiledMethod by: aMessageNode of: aMethodNode notImplemented: aCollectionOfNotImplementedMethods

	compiledMethod := aCompiledMethod.
	messageNode := aMessageNode.
	methodNode := aMethodNode.
	notImplemented := aCollectionOfNotImplementedMethods! !

!TypeCheckingDragonError methodsFor: 'not implemented types' stamp: 'HAW 30/Dec/2026, 7:38:16 pm (UTC)'!
notImplementedTypes

	^notImplemented collect: [ :aNotImplementedMethod | aNotImplementedMethod actualClass ]! !

!TypeCheckingDragonError methodsFor: 'printing' stamp: 'HAW 30/Dec/2026, 7:38:16 pm (UTC)'!
problemDescription

	^self selector identifierPrintString, ' not implemented in ', self notImplementedTypes asCommaStringAnd! !

!TypeCheckingDragonError methodsFor: 'printing' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
problemTypeIdentifierString

	^'Error'! !

!TypeCheckingDragonError methodsFor: 'testing' stamp: 'HAW 30/Dec/2026, 7:38:16 pm (UTC)'!
isError

	^true! !

!TypeCheckingDragonError class methodsFor: 'instance creation' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
forNotImplemented: aCollectionOfNotImplementedMethods on: aCompiledMethod by: aMessageNode of: aMethodNode

	^self new
		initializeOn: aCompiledMethod
		by: aMessageNode
		of: aMethodNode
		notImplemented: aCollectionOfNotImplementedMethods! !

!TypeCheckingDragonIncompleteInformation methodsFor: 'initialization' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
initializeOn: aCompiledMethod by: aMessageNode of: aMethodNode describedAs: aDescription

	compiledMethod := aCompiledMethod.
	messageNode := aMessageNode.
	methodNode := aMethodNode.
	description := aDescription! !

!TypeCheckingDragonIncompleteInformation methodsFor: 'printing' stamp: 'HAW 30/Dec/2026, 9:34:48 pm (UTC)'!
problemDescription

	^description! !

!TypeCheckingDragonIncompleteInformation methodsFor: 'printing' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
problemTypeIdentifierString

	^'Alert'! !

!TypeCheckingDragonIncompleteInformation methodsFor: 'testing' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
isAlert

	^true! !

!TypeCheckingDragonIncompleteInformation class methodsFor: 'instance creation' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
canNotDeduceReceiverTypeDueTo: aReasonDescription on: aCompiledMethod by: aMessageNode of: aMethodNode

	^self
		on: aCompiledMethod
		by: aMessageNode
		of: aMethodNode
		describedAs: (self canNotDeduceReceiverTypeDueToDescription: aReasonDescription)! !

!TypeCheckingDragonIncompleteInformation class methodsFor: 'instance creation' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
on: aCompiledMethod by: aMessageNode of: aMethodNode

	^self
		on: aCompiledMethod
		by: aMessageNode
		of: aMethodNode
		describedAs: self noTypesCollectedDescription! !

!TypeCheckingDragonIncompleteInformation class methodsFor: 'instance creation' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
on: aCompiledMethod by: aMessageNode of: aMethodNode describedAs: aDescription

	^self new
		initializeOn: aCompiledMethod
		by: aMessageNode
		of: aMethodNode
		describedAs: aDescription! !

!TypeCheckingDragonIncompleteInformation class methodsFor: 'descriptions' stamp: 'HAW 30/Dec/2026, 9:34:48 pm (UTC)'!
noTypesCollectedDescription

	^'No type information on receiver collected'! !

!TypeCheckingDragonWarning methodsFor: 'initialization' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
initializeOn: aCompiledMethod by: aMessageNode of: aMethodNode reason: aReasonDescription

	compiledMethod := aCompiledMethod.
	messageNode := aMessageNode.
	methodNode := aMethodNode.
	reason := aReasonDescription! !

!TypeCheckingDragonWarning methodsFor: 'printing' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
problemDescription

	^reason! !

!TypeCheckingDragonWarning methodsFor: 'printing' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
problemTypeIdentifierString

	^'Warning'! !

!TypeCheckingDragonWarning methodsFor: 'testing' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
isWarning

	^true! !

!TypeCheckingDragonWarning class methodsFor: 'instance creation' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
canNotDeduceReceiverTypeDueTo: aReasonDescription on: aCompiledMethod by: aMessageNode of: aMethodNode

	^self new
		initializeOn: aCompiledMethod
		by: aMessageNode
		of: aMethodNode
		reason: (self canNotDeduceReceiverTypeDueToDescription: aReasonDescription)! !

!ManyTypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
methodNotAnnotatingTypes

	'something' size! !

!ManyTypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
methodWithManyTypeErrors

	1 date.
	'hello' factorial! !

!ManyTypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
methodWithReceiverWithNoTypes

	| temp1 |

	false ifTrue: [
		temp1 := 1.
		temp1 date ]! !

!ManyTypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
methodWithTypeError

	1 date! !

!ManyTypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
methodWithWarningForError

	1 date first! !

!ManyTypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
methodWithoutTypeErrors

	1 + 1! !

!TypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 7:41:20 pm (UTC)'!
methodInstanceNotIndexable

	15 size! !

!TypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 7:41:20 pm (UTC)'!
methodSumsNumber: aNumber anotherNumber: anotherNumber

	anotherNumber + aNumber! !

!TypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
methodTypedCorrectlyEnableTyping

	1 + 1! !

!TypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 8:40:52 pm (UTC)'!
methodWithCollectionWithNoTypeError

	| collection |

	collection := OrderedCollection with: 1.
	collection do: [ :item | item factorial ]! !

!TypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 9:14:07 pm (UTC)'!
methodWithIfNotNilWithoutBlock

	| v1 |

	v1 := nil.
	v1 := 1.

	v1 ifNotNil: v1 + 1! !

!TypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
methodWithManyMessageNotUnderstood

	'false' not factorial! !

!TypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 7:41:20 pm (UTC)'!
methodWithMessageArgumentToResolve

	self methodSumsNumber: '10' factorial anotherNumber: '5' factorial! !

!TypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
methodWithMessageNestedNotUnderstoodOnReceiver

	'false' not not! !

!TypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 7:38:16 pm (UTC)'!
methodWithMessageNotUnderstood

	'false' not! !

!TypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 8:40:53 pm (UTC)'!
methodWithMessageNotUnderstoodInCascade

	'false' size; not! !

!TypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 8:40:53 pm (UTC)'!
methodWithMessageSentToTheResultOfOneSentToACastedVariable

	| v1 |

	v1 := nil.
	v1 := 1.

	^v1 ifNil: [ 'no number' ] ifNotNil: [ v1 odd printString ]! !

!TypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 7:41:20 pm (UTC)'!
methodWithMessageWithNoReturnTypes

	(self methodSumsNumber: 1 anotherNumber: 1) factorial! !

!TypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 7:38:16 pm (UTC)'!
methodWithPrimitive

	<primitive: 111>
	'false' not! !

!TypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
methodWithReceiverWithNoTypes

	nilVariableWithNoType size! !

!TypeCheckerDragonTestMethods methodsFor: 'test data' stamp: 'HAW 30/Dec/2026, 8:40:52 pm (UTC)'!
methodWithVariableWithManyTypes

	| v1 |

	v1 := OrderedCollection new.
	v1 := 'true'.
	v1 := 5.

	v1 factorial! !

!TypeCheckingResultWindow methodsFor: 'menu building' stamp: 'HAW 18/Jul/2019, 3:41:43 am (UTC)'!
messageListMenu

	| aMenu |

	aMenu _ MenuMorph new defaultTarget: self.
	aMenu addTitle: 'Errors & Warnings'.
	aMenu
		addItemsFromDictionaries: `{
			{
				#label 			-> 		'remove'.
				#object 			-> 		#model.
				#selector 		-> 		#removeMessageFromBrowserKeepingLabel.
				#icon 			-> 		#listRemoveIcon
			} asDictionary.
		}`.

	^ aMenu! !

!TypeCheckingResultWindow class methodsFor: 'instance creation' stamp: 'HAW 12/Aug/2019, 2:28:38 am (UTC)'!
openFor: aTypeChecker labelTrail: aLabelTrail showingProblems: showingProblems

	| window model |

	model := TypeCheckingResultSet for: aTypeChecker showingProblems: showingProblems.
	window := super open: model label: 'Type checking result for ', aLabelTrail.
	model messageListIndex: 1.

	^window
	! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries - private' stamp: 'HAW 3/May/2020, 10:30:12 pm (UTC)'!
addCommonMessagesStartingWith: prefixedSelectors

	| selectorsCollector |

	selectorsCollector := AutoCompleterSelectorsCollector for: prefix.

	entries := selectorsCollector
		addedSelectors: prefixedSelectors;
		addSelectorsOfAll: selectorsClasses upTo: Object;
		addSelectorsOf: Object;
		entriesToShow.

	self addCommonMessagesToEntries: prefixedSelectors.

	possibleInvalidSelectors := selectorsCollector possibleInvalidSelectors! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries - private' stamp: 'HAW 20/Dec/2026, 4:36:47 pm (UTC)'!
addCommonMessagesToEntries: prefixedSelectors

	^ prefixedSelectors notEmpty ifTrue: [
		entries addAllFirst: prefixedSelectors asSortedCollection.
		entries size > 1 ifTrue: [ entries addFirst: self class commonSelectorsEntry ].
	 ]! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries - private' stamp: 'HAW 20/Dec/2026, 4:35:38 pm (UTC)'!
computeEntriesOfUnaryMessageReturnNamed: aSelector

	| liveType |

	liveType := self
		withMethodNodeDo: [ :methodNode | self returnTypeOfNodeUnderCursorIn: methodNode at: currentRange end]
		ifError: [ :anError | EmptyLiveType new ].

	self computeMessageEntriesForLiveType: liveType! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries - private' stamp: 'HAW 20/Dec/2026, 4:34:25 pm (UTC)'!
computeMessageEntriesForClasses: classes understanding: commonSelectors

	selectorsClasses := classes.

	"If Object is not in the superclasses chain, then it means we are working with ProtoObject or any of its
	subclasses outside the Object hierarchy, so the common selectors are ProtoObject ones - Hernan"
	(self isObjectInTheHierarchyOfAll: classes)
		ifTrue: [ self addCommonMessagesStartingWith: (commonSelectors select: [ :aSelector | aSelector beginsWith: prefix ]) ]
		ifFalse: [ entries := (ProtoObject selectors select: [ :aSelector | aSelector beginsWith: prefix ]) sorted ].

	self ifEmptyEntriesShowAllPrefixedSelectors! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries - private' stamp: 'HAW 20/Dec/2026, 4:34:25 pm (UTC)'!
computeMessageEntriesForCommonSuperclass: aCommonSuperclass of: classes

	| selectorsCollector |

	selectorsClasses := classes.
	selectorsCollector := AutoCompleterSelectorsCollector for: prefix.
	entries := selectorsCollector
		addSelectorsOf: aCommonSuperclass upTo: Object;
		addSelectorsOfAll: classes upTo: aCommonSuperclass;
		addSelectorsOf: Object;
		entriesToShow.

	possibleInvalidSelectors := selectorsCollector possibleInvalidSelectors.

	self ifEmptyEntriesShowAllPrefixedSelectors! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries - private' stamp: 'HAW 20/Dec/2026, 4:34:25 pm (UTC)'!
computeMessageEntriesForLiveType: aLiveType

	self isPreviousMessageSendBinary
		ifTrue: [ self computeMessageEntriesWithBinaryMessageForLiveType: aLiveType ]
		ifFalse: [ self computeMessageEntriesWithoutBinaryMessageForLiveType: aLiveType ]! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries - private' stamp: 'HAW 20/Dec/2026, 4:35:38 pm (UTC)'!
computeMessageEntriesOfCascadeReceiver

	 | positionBeforeSemiColon liveType |

	positionBeforeSemiColon := currentRange end - 1.

	"I have to parse excluding the last semi-colon because if not a syntax error will be signaled
	because the cascade message is not finished - Hernan"
	liveType := self
		withMethodNodeOf: (parser source first: positionBeforeSemiColon)
		do: [ :methodNode | self typeOfCascadeReceiverIn: methodNode at: positionBeforeSemiColon ]
		ifError: [ :anError | EmptyLiveType new ].

	self computeMessageEntriesForLiveType: liveType! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries - private' stamp: 'HAW 20/Dec/2026, 4:35:38 pm (UTC)'!
computeMessageEntriesOfEnclosedExpressionReturn

	 | liveType |

	liveType := self
		withMethodNodeDo: [ :methodNode |
			self
				returnTypeOfEnclosedExpresionIn: methodNode
				at: (allRanges at: self indexOfNoRightParenthesis) end ]
		ifError: [ :anError | EmptyLiveType new ].

	self computeMessageEntriesForLiveType: liveType! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries - private' stamp: 'HAW 20/Dec/2026, 4:34:25 pm (UTC)'!
computeMessageEntriesWithoutBinaryMessageForLiveType: aLiveType

	aLiveType
		withCommonSuperclassDo: [ :aCommonSuperclass :classes |
			self computeMessageEntriesForCommonSuperclass: aCommonSuperclass of: classes ]
		ifNone: [ :commonSelectors :classes |
			self computeMessageEntriesForClasses: classes understanding: commonSelectors ]
		ifUnknown: [ self computeMessageEntriesForUnknowClass ]! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries - private' stamp: 'HAW 4/May/2020, 7:12:33 pm (UTC)'!
indexOfNoRightParenthesis

	| currentIndex |

	currentIndex := allRanges size - 1.
	[ currentIndex > 1 and: [
	(allRanges at: currentIndex) rangeType beginsWith: #'rightParenthesis']] whileTrue: [ currentIndex := currentIndex - 1 ].

	^currentIndex
			! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries - private' stamp: 'HAW 20/Dec/2026, 4:34:25 pm (UTC)'!
isObjectInTheHierarchyOfAll: classes

	^classes allSatisfy: [ :aClass | aClass includesBehavior: Object ]! !

!LiveTypingSmalltalkCompleter methodsFor: 'selector documentation' stamp: 'HAW 14/Oct/2025, 12:53:20 pm (UTC)'!
documentationOf: aMethod

	^aMethod isAnnotatingTypes
		ifTrue: [ aMethod liveTypingAutoCompleterDocumentation ]
		ifFalse: [ | documentation | 
			documentation := aMethod dynamicTypingAutoCompleterDocumentation.
			documentation := documentation, (Text string: String newLineString, '<No type info>' attributes: {TextColor red}).
			documentation ]! !

!LiveTypingSmalltalkCompleter methodsFor: 'parse node manipulation' stamp: 'jmv 26/Apr/2021, 10:35:38 pm (UTC)'!
tryToRecoverFromSyntaxError: aSyntaxErrorNotification withMethodNodeOf: aSourceCode do: doBlock ifError: anErrorBlock

	^ aSyntaxErrorNotification errorMessage = 'right parenthesis expected'
		ifTrue: [ self withMethodNodeOf: aSourceCode, ')' do: doBlock handlingSyntaxErrorOrIfError: anErrorBlock ]
		ifFalse: [ self withMethodNodeOf: self allSource do: doBlock ifError: anErrorBlock ]
	! !

!LiveTypingSmalltalkCompleter methodsFor: 'parse node manipulation' stamp: 'jmv 26/Apr/2021, 10:35:43 pm (UTC)'!
tryToRecoverFromSyntaxErrorWithMethodNodeDo: doBlock ifError: anErrorBlock

	^ self withMethodNodeOf: self allSource do: doBlock ifError: anErrorBlock
	! !

!LiveTypingSmalltalkCompleter methodsFor: 'parse node manipulation' stamp: 'HAW 4/May/2020, 5:55:17 pm (UTC)'!
withMethodNodeDo: doBlock ifError: anErrorBlock

	^ self
		withMethodNodeOf: parser source
		do: doBlock
		handlingSyntaxErrorOrIfError: anErrorBlock! !

!LiveTypingSmalltalkCompleter methodsFor: 'parse node manipulation' stamp: 'HAW 4/May/2020, 5:57:42 pm (UTC)'!
withMethodNodeOf: aSourceCode do: doBlock handlingSyntaxErrorOrIfError: anErrorBlock

	^self
		withMethodNodeOf: aSourceCode
		do: doBlock
		ifError: [ :anError |
			(anError isKindOf: SyntaxErrorNotification)
				ifTrue: [ self tryToRecoverFromSyntaxError: anError withMethodNodeOf: aSourceCode do: doBlock ifError: anErrorBlock ]
				ifFalse: [ anErrorBlock value: anError ]]
	! !

!LiveTypingSmalltalkCompleter methodsFor: 'parse node manipulation' stamp: 'HAW 3/May/2020, 4:55:57 am (UTC)'!
withMethodNodeOf: aSourceCode do: doBlock ifError: anErrorBlock

	^ [[ | methodNode noPattern |

		noPattern := (model is: #providesBindings)
			or: [(model is: #hasTextProvider)
				and: [ (model textProvider is: #providesBindings)
					and: [ (model textProvider is: #CodeProvider) not]]].

		methodNode := (parser classOrMetaClass ifNil: [ UndefinedObject ])
			methodNodeFor: aSourceCode
			noPattern: noPattern .
		doBlock value: methodNode ]
		on: UndeclaredVariableReference
		do: [  :anUndeclareVariableReference | anUndeclareVariableReference declareTempAndResume ]]
		on: Error - MessageNotUnderstood
		do: anErrorBlock

	! !

!LiveTypingSmalltalkCompleter methodsFor: 'return type' stamp: 'HAW 4/May/2020, 7:26:54 pm (UTC)'!
argumentOf: nodeToAnalyze ifPreviousIsBinaryMessageIn: methodNode

	^(self isPreviousMessageSendBinary and: [ nodeToAnalyze isMessageNode and: [ nodeToAnalyze isInfix ]])
		ifTrue: [ self handleArgumentOf: nodeToAnalyze whenPreviousIsBinaryMessage: methodNode ]
		ifFalse: [ nodeToAnalyze ]


! !

!LiveTypingSmalltalkCompleter methodsFor: 'return type' stamp: 'HAW 4/May/2020, 7:27:17 pm (UTC)'!
handleArgumentOf: nodeToAnalyze whenPreviousIsBinaryMessage: methodNode

	| argument |

	argument := nodeToAnalyze arguments first.
	argument isMessageNode ifTrue: [
		methodNode
			rangeForNode: argument selector
			ifAbsent: [  argument := argument receiver  ]].

	^argument! !

!LiveTypingSmalltalkCompleter methodsFor: 'return type' stamp: 'HAW 20/Dec/2026, 4:35:38 pm (UTC)'!
liveTypeOf: aNodeUnderCursor in: aMethodNode

	| methodToAnalyze methodClass |

	methodClass := aMethodNode encoder classEncoding.
	methodToAnalyze := methodClass compiledMethodAt: aMethodNode selector ifAbsent: [ NotImplementedMethod class: methodClass selector: aMethodNode selector ].

	^aNodeUnderCursor liveTypeIn: methodToAnalyze addingIncompleteTypeInfoTo: Set new! !

!LiveTypingSmalltalkCompleter methodsFor: 'return type' stamp: 'HAW 20/Dec/2026, 4:35:38 pm (UTC)'!
returnTypeOfEnclosedExpresionIn: methodNode at: aPosition

	^ methodNode
		withTopParseNodeIncluding: aPosition
		do: [ :aNodeUnderCursor | | nodeToAnalyze |
			nodeToAnalyze := aNodeUnderCursor isReturn ifTrue: [ aNodeUnderCursor expr ] ifFalse: [ aNodeUnderCursor ].
			nodeToAnalyze := self argumentOf: nodeToAnalyze ifPreviousIsBinaryMessageIn: methodNode.
			self liveTypeOf: nodeToAnalyze in: methodNode ]
		ifAbsent: [ EmptyLiveType new ]! !

!LiveTypingSmalltalkCompleter methodsFor: 'return type' stamp: 'HAW 20/Dec/2026, 4:35:38 pm (UTC)'!
returnTypeOfNodeUnderCursorIn: methodNode at: aPosition

	^methodNode
		withParseNodeIncluding: aPosition
		do: [ :aNodeUnderCursor | self liveTypeOf: aNodeUnderCursor in: methodNode ]
		ifAbsent: [ EmptyLiveType new ]! !

!LiveTypingSmalltalkCompleter methodsFor: 'return type' stamp: 'HAW 20/Dec/2026, 4:35:38 pm (UTC)'!
typeOfCascadeReceiverIn: methodNode at: aPosition

	^methodNode
		withTopParseNodeIncluding: aPosition
		do: [ :aNodeUnderCursor | self liveTypeOf: aNodeUnderCursor receiverOrCascadeReceiver in: methodNode ]
		ifAbsent: [ EmptyLiveType new ]! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries with binary as previos - private' stamp: 'HAW 20/Dec/2026, 10:40:05 pm (UTC)'!
addBinarySelectorsTo: selectorsCollector classes: classes for: aLiveType with: hierarchyRoot

	aLiveType
		withCommonSuperclassDo: [ :aCommonSuperclass :classesOfLiveType |
			classes addAll: classesOfLiveType; add: aCommonSuperclass.
			selectorsCollector
				addKeywordSelectorsOf: aCommonSuperclass upTo: hierarchyRoot;
				addKeywordSelectorsOfAll: classesOfLiveType upTo: aCommonSuperclass;
				addKeywordSelectorsOf: hierarchyRoot ]
		ifNone: [ :commonSelectors :classesOfLiveType |
			classes addAll: classesOfLiveType.
			selectorsCollector
				addKeywordSelectorsOfAll: classesOfLiveType upTo: hierarchyRoot;
				addKeywordSelectorsOf: hierarchyRoot ]
		ifUnknown: [ selectorsCollector addKeywordSelectorsOf: hierarchyRoot ]! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries with binary as previos - private' stamp: 'HAW 4/Dec/2019, 6:49:36 pm (UTC)'!
computeMessageEntriesWithBinaryMessageForClass: aClass

	self
		computeMessageEntriesWithBinaryMessageForClass: aClass
		collectingWith: (AutoCompleterSelectorsCollector for: prefix)
		asRoot: Object! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries with binary as previos - private' stamp: 'HAW 2/May/2020, 8:10:20 pm (UTC)'!
computeMessageEntriesWithBinaryMessageForClass: aClass
	collectingWith: selectorsCollector
	asRoot: hierarchyRoot

	| classes |

	classes := Set new.
	"In the case of sending a message to super in ProtoObject, aClass will be nil because
	ProtoObject has no superclass - Hernan"
	aClass ifNotNil: [ classes add: aClass ].
	selectorsCollector addUnaryAndBinarySelectorsOf: aClass.

	self
		computeMessageEntriesWithBinaryMessageForClasses: classes
		collectingWith: selectorsCollector
		asRoot: hierarchyRoot

	! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries with binary as previos - private' stamp: 'HAW 20/Dec/2026, 4:35:38 pm (UTC)'!
computeMessageEntriesWithBinaryMessageForClasses: classes
	collectingWith: selectorsCollector
	asRoot: hierarchyRoot

	self
		withMethodNodeDo: [ :methodNode | | binaryMessageLiveType |
			binaryMessageLiveType := self returnTypeOfNodeUnderCursorIn: methodNode at: possibleBinarySendRange end.
			self addBinarySelectorsTo: selectorsCollector classes: classes for: binaryMessageLiveType with: hierarchyRoot ]
		ifError: [ :anError | ].

	selectorsClasses := classes asArray.
	entries := selectorsCollector entriesToShow.
	possibleInvalidSelectors := selectorsCollector possibleInvalidSelectors.! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries with binary as previos - private' stamp: 'HAW 20/Dec/2026, 4:34:25 pm (UTC)'!
computeMessageEntriesWithBinaryMessageForClasses: classes understanding: commonSelectors

	| isObjectInTheHierarchy prefixedSelectors selectorsCollector |

	"If Object is not in the superclasses chain, then it means we are working with ProtoObject or any of its
	subclasses outside the Object hierarchy, so the common selectors are ProtoObject ones - Hernan"
	isObjectInTheHierarchy := self isObjectInTheHierarchyOfAll: classes.
	prefixedSelectors := (isObjectInTheHierarchy ifTrue: [ commonSelectors ] ifFalse: [ ProtoObject selectors ])
		select: [ :aSelector | (aSelector beginsWith: prefix) and: [ aSelector isKeyword not ]].

	selectorsCollector := AutoCompleterSelectorsCollector for: prefix.
	selectorsCollector addedSelectors: prefixedSelectors.

	isObjectInTheHierarchy ifTrue: [
		selectorsCollector
			addUnaryAndBinarySelectorsOfAll: classes upTo: Object;
			addUnaryAndBinarySelectorsOf: Object ].

	self
		computeMessageEntriesWithBinaryMessageForClasses: classes asSet
		collectingWith: selectorsCollector
		asRoot: Object.

	self addCommonMessagesToEntries: prefixedSelectors.

	self ifEmptyEntriesShowAllPrefixedSelectors! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries with binary as previos - private' stamp: 'HAW 20/Dec/2026, 4:34:25 pm (UTC)'!
computeMessageEntriesWithBinaryMessageForCommonSuperclass: aCommonSuperclass of: classes

	| selectorsCollector |

	selectorsCollector := AutoCompleterSelectorsCollector for: prefix.
	selectorsCollector
		addUnaryAndBinarySelectorsOf: aCommonSuperclass upTo: Object;
		addUnaryAndBinarySelectorsOfAll: classes upTo: aCommonSuperclass;
		addUnaryAndBinarySelectorsOf: Object.

	self
		computeMessageEntriesWithBinaryMessageForClasses: classes asSet
		collectingWith: selectorsCollector
		asRoot: Object.

	self ifEmptyEntriesShowAllPrefixedSelectors! !

!LiveTypingSmalltalkCompleter methodsFor: 'message entries with binary as previos - private' stamp: 'HAW 20/Dec/2026, 4:34:25 pm (UTC)'!
computeMessageEntriesWithBinaryMessageForLiveType: aLiveType

	aLiveType
		withCommonSuperclassDo: [ :aCommonSuperclass :classes |
			self computeMessageEntriesWithBinaryMessageForCommonSuperclass: aCommonSuperclass of: classes ]
		ifNone: [ :commonSelectors :classes |
			self computeMessageEntriesWithBinaryMessageForClasses: classes understanding: commonSelectors ]
		ifUnknown: [ self computeMessageEntriesForUnknowClass ]! !

!LiveTypingSmalltalkCompleter class methodsFor: 'testing' stamp: 'HAW 8/Feb/2019, 9:35:04 pm (UTC)'!
isForCurrentTypeSystem

	^ Smalltalk isLiveTypingInstalled ! !

!LiveTypingSmalltalkCompleter class methodsFor: 'category entries' stamp: 'HAW 20/Dec/2026, 4:36:47 pm (UTC)'!
commonSelectorsEntry

	^'-- common selectors excluding Object'! !

!NotImplementedMethod methodsFor: 'compiled method protocol' stamp: 'HAW 13/Sep/2026, 10:37:39 pm (UTC)'!
returnLiveType

	^LiveType for: self returnTypes! !

!NotImplementedMethod methodsFor: 'compiled method protocol' stamp: 'HAW 24/Oct/2018, 11:12:40 pm (UTC)'!
returnTypes

	^#()! !

!NotImplementedMethod methodsFor: 'compiled method protocol' stamp: 'HAW 19/Dec/2026, 6:43:25 pm (UTC)'!
typeInfoOfVariableNamed: aVariableName ifAbsent: anAbsentBlock

	^anAbsentBlock value! !

!NotImplementedMethod methodsFor: 'compiled method protocol' stamp: 'HAW 16/Jul/2019, 7:48:57 pm (UTC)'!
typesOfInstanceVariableNamed: anInstVarName ifAbsent: aBlock

	^self actualClass typesOfInstanceVariableNamed: anInstVarName ifAbsent: aBlock! !

!NotImplementedMethod methodsFor: 'compiled method protocol' stamp: 'HAW 24/Oct/2018, 11:09:43 pm (UTC)'!
typesOfVariableNamed: aVarName ifAbsent: aBlockClosure

	"I have not been compiled yet, so there is no info about parameters or temps - Hernan"
	^aBlockClosure value! !

!NotImplementedMethod methodsFor: 'setting' stamp: 'HAW 4/Apr/2019, 11:46:05 am (UTC)'!
setStandardClass: aClass methodSymbol: aSelector

	super setStandardClass: aClass methodSymbol: aSelector.
	self prefixStringVersionWith: self class notImplementedStringVersionHeader ! !

!NotImplementedMethod methodsFor: 'senders' stamp: 'HAW 4/Apr/2019, 11:09:37 am (UTC)'!
actualSendersOf: aCompiledMethod

	^#()! !

!NotImplementedMethod methodsFor: 'auto complete' stamp: 'HAW 4/Apr/2019, 11:25:03 am (UTC)'!
dynamicTypingAutoCompleterDocumentation

	^'' asText! !

!NotImplementedMethod methodsFor: 'auto complete' stamp: 'HAW 4/Apr/2019, 11:33:15 am (UTC)'!
liveTypingAutoCompleterDocumentation

	^'' asText! !

!NotImplementedMethod methodsFor: 'testing' stamp: 'HAW 4/Apr/2019, 11:22:15 am (UTC)'!
doesOnlySurelySend: aCompiledMethod

	^false! !

!NotImplementedMethod methodsFor: 'testing' stamp: 'HAW 2/Jan/2020, 10:11:54 am (UTC)'!
hasVariableBindingTo: aClass

	^false! !

!NotImplementedMethod methodsFor: 'testing' stamp: 'HAW 24/Aug/2022, 9:55:27 pm (UTC)'!
isTestMethod

	^false! !

!NotImplementedMethod methodsFor: 'testing' stamp: 'HAW 2/Jan/2020, 9:42:19 am (UTC)'!
referencesParameterAt: parameterIndex

	^false! !

!NotImplementedMethod methodsFor: 'printing' stamp: 'HAW 2/Jan/2020, 6:12:09 pm (UTC)'!
printClassAndSelectorOn: aStream

	aStream nextPutAll: 'Not Implemented '.
	super printClassAndSelectorOn: aStream ! !

!NotImplementedMethod class methodsFor: 'string version' stamp: 'HAW 19/Aug/2021, 6:04:51 pm (UTC)'!
notImplementedStringVersionHeader

	^'Not implemented'! !

!PossibleSender methodsFor: 'initialization' stamp: 'HAW 4/Apr/2019, 11:49:33 am (UTC)'!
initializeWithPossibleMessageSends: aPossibleMessageSends

	possibleMessageSends := Set newFrom: aPossibleMessageSends.
	self prefixStringVersionWith: self class possibleSenderStringVersionHeader ! !

!PossibleSender methodsFor: 'possible message sends' stamp: 'HAW 18/Mar/2019, 4:25:12 pm (UTC)'!
addPossibleMessageSends: aPossibleMessageSend

	possibleMessageSends add: aPossibleMessageSend ! !

!PossibleSender methodsFor: 'possible message sends' stamp: 'HAW 13/Mar/2019, 7:06:34 pm (UTC)'!
withPossibleMessageSendsDo: aBlock

	possibleMessageSends do: aBlock! !

!PossibleSender methodsFor: 'message sends ranges' stamp: 'HAW 22/Dec/2026, 1:14:35 pm (UTC)'!
possibleMessageSendsRanges

	| compiledMethod possibleMessageSendsAsStrings ranges |

	ranges := Set new.
	compiledMethod := self compiledMethodIfAbsent: [ ^#() ].

	"This is good enoght but not nice... parse node equality is identity and the possible message send nodes where generated
	using other method node that the one we use here, so I look for printString in the sourceRanges, a hack that works but could
	generate invalid ranges if the printString of really different message sends are equal... but is good enought for now.
	I do not use methodNode rawSourceRanges becuase it regenerates the code and it is necessary here... I beleive :-).
	If the compiledMethod would keep the methodNode all this would not be necesary... - Hernan"
	possibleMessageSendsAsStrings := possibleMessageSends collect: [ :possibleMessageSend |
		possibleMessageSend key printString ].
	compiledMethod notOptimizedMethodNode encoder rawSourceRanges keysAndValuesDo: [ :parseNode :range |
		(possibleMessageSendsAsStrings includes: parseNode printString) ifTrue: [ ranges add: range ]].

	^ranges! !

!PossibleSender methodsFor: 'message sends ranges' stamp: 'HAW 22/Dec/2026, 1:14:35 pm (UTC)'!
rangesOf: aSentSelector whenSendTo: aReceiverTypes

	^self possibleMessageSendsRanges! !

!PossibleSender methodsFor: 'message sends ranges' stamp: 'HAW 22/Dec/2026, 1:14:35 pm (UTC)'!
rangesOfSendsOfAll: sentImplementors

	^self possibleMessageSendsRanges! !

!PossibleSender methodsFor: 'testing' stamp: 'HAW 21/Aug/2019, 2:28:46 am (UTC)'!
isPossibleSender

	^true! !

!PossibleSender class methodsFor: 'instance creation' stamp: 'HAW 10/Aug/2019, 3:01:24 pm (UTC)'!
in: aSender withPossibleMessageSends: aPossibleMessageSends

	| newInstance |

	newInstance := self method: aSender.
	^newInstance initializeWithPossibleMessageSends: aPossibleMessageSends ! !

!PossibleSender class methodsFor: 'string version' stamp: 'HAW 19/Aug/2021, 6:04:21 pm (UTC)'!
possibleSenderStringVersionHeader

	^'Possible'! !

!PossibleMessageNodeReference methodsFor: 'initialization' stamp: 'FB 19/Mar/2022, 10:23:16 pm (UTC)'!
messageNode: aMessageNode selector: aSelector class: aClass completeSourceRange: aCompleteSourceRange

	super messageNode: aMessageNode selector: aSelector class: aClass completeSourceRange: aCompleteSourceRange.
	self prefixStringVersionWith: self class possibleMessageSendStringVersionHeader.! !

!PossibleMessageNodeReference methodsFor: 'testing' stamp: 'FB 19/Mar/2022, 10:13:17 pm (UTC)'!
isPossibleMessageSend

	^true! !

!PossibleMessageNodeReference class methodsFor: 'printing' stamp: 'FB 19/Mar/2022, 10:10:06 pm (UTC)'!
possibleMessageSendStringVersionHeader

	"TODO: duplicated code from PossibleSender"

	^'Possible'! !

!PossibleMessageNodeReference class methodsFor: 'instance creation' stamp: 'FB 19/Mar/2022, 10:15:35 pm (UTC)'!
messageNode: aMessageNode selector: aSelector class: aClass completeSourceRange: aCompleteSourceRange

	^self new messageNode: aMessageNode selector: aSelector class: aClass completeSourceRange: aCompleteSourceRange.! !

!ChangeKeywordsSelectorOrderWithActualScope methodsFor: 'initialization' stamp: 'JEC 16/Nov/2025, 1:18:53 pm (UTC)'!
initilaizeWithPossibleMessageSends: aShouldRenamePossibleMessageSends

	shouldChangePossibleMessageSends := aShouldRenamePossibleMessageSends ! !

!ChangeKeywordsSelectorOrderWithActualScope methodsFor: 'rename senders - private' stamp: 'JEC 16/Nov/2025, 1:18:35 pm (UTC)'!
messageSendSelectorKeywordPositionsIn: aMethodNode

	^aMethodNode
		actualMessageSendsSelectorPositionsOfAll: implementors
		ifAbsent: [ #() ]
		withPossibleMessageSends: shouldChangePossibleMessageSends.! !

!ChangeKeywordsSelectorOrderWithActualScope class methodsFor: 'instance creation' stamp: 'JEC 16/Nov/2025, 1:19:49 pm (UTC)'!
from: anOldSelector to: aNewSelector implementors: aCollectionOfImplementors senders: aCollectionOfSenders withPossibleMessageSends: shouldRenamePossibleMessageSends

	self assertReceiverTypesOfAll: aCollectionOfSenders areIncludedInAllTypesOf: aCollectionOfImplementors.

	^(super from: anOldSelector to: aNewSelector implementors: aCollectionOfImplementors senders: aCollectionOfSenders)
		initilaizeWithPossibleMessageSends: shouldRenamePossibleMessageSends! !

!ChangeKeywordsSelectorOrderWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'JEC 16/Nov/2025, 1:20:06 pm (UTC)'!
from: anOldSelector to: aNewSelector implementors: aCollectionOfImplementors senders: aCollectionOfSenders

	self shouldNotImplement ! !

!ChangeKeywordsSelectorOrderWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'JEC 16/Nov/2025, 1:20:11 pm (UTC)'!
from: anOldSelector to: aNewSelector in: aClassToRefactor

	self shouldNotImplement ! !

!ChangeKeywordsSelectorOrderWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'JEC 16/Nov/2025, 1:20:17 pm (UTC)'!
from: anOldSelector to: aNewSelector inCategoriesAndHierarchyOf: aClass organizedBy: anOrganization

	self shouldNotImplement ! !

!ChangeKeywordsSelectorOrderWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'JEC 16/Nov/2025, 1:20:23 pm (UTC)'!
from: anOldSelector to: aNewSelector inCategoryOf: aClass organizedBy: anOrganization

	self shouldNotImplement ! !

!ChangeKeywordsSelectorOrderWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'JEC 16/Nov/2025, 1:20:29 pm (UTC)'!
from: anOldSelector to: aNewSelector inHierarchyOf: aClass

	self shouldNotImplement ! !

!ChangeKeywordsSelectorOrderWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'JEC 16/Nov/2025, 1:20:35 pm (UTC)'!
from: anOldSelector to: aNewSelector inSystem: aSystem

	self shouldNotImplement ! !

!RenameSelectorWithActualScope methodsFor: 'rename senders - private' stamp: 'HAW 1/Jan/2020, 10:57:00 pm (UTC)'!
messageSendSelectorKeywordPositionsIn: aMethodNode

	^aMethodNode
		actualMessageSendsSelectorPositionsOfAll: implementors
		ifAbsent: [ #() ]
		withPossibleMessageSends: shouldChangePossibleMessageSends.

! !

!RenameSelectorWithActualScope methodsFor: 'rename senders - private' stamp: 'HAW 15/Sep/2026, 12:13:35 am (UTC)'!
sendRangesToReparenthesizeIn: aMethodNode

	^aMethodNode
		actualMessageSendRangesOfAll: implementors
		ifAbsent: [ #() ]
		withPossibleMessageSends: shouldChangePossibleMessageSends! !

!RenameSelectorWithActualScope methodsFor: 'initialization' stamp: 'HAW 1/Jan/2020, 10:50:27 pm (UTC)'!
initilaizeWithPossibleMessageSends: aShouldRenamePossibleMessageSends

	shouldChangePossibleMessageSends := aShouldRenamePossibleMessageSends ! !

!RenameSelectorWithActualScope class methodsFor: 'instance creation' stamp: 'HAW 14/Mar/2019, 4:45:50 pm (UTC)'!
from: anOldSelector to: aNewSelector implementors: aCollectionOfImplementors senders: aCollectionOfSenders withPossibleMessageSends: shouldRenamePossibleMessageSends

	self assertReceiverTypesOfAll: aCollectionOfSenders areIncludedInAllTypesOf: aCollectionOfImplementors.

	^(super from: anOldSelector to: aNewSelector implementors: aCollectionOfImplementors senders: aCollectionOfSenders)
		initilaizeWithPossibleMessageSends: shouldRenamePossibleMessageSends! !

!RenameSelectorWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'HAW 17/Aug/2019, 3:01:15 pm (UTC)'!
from: anOldSelector to: aNewSelector implementors: aCollectionOfImplementors senders: aCollectionOfSenders

	self shouldNotImplement ! !

!RenameSelectorWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'HAW 17/Aug/2019, 3:01:34 pm (UTC)'!
from: anOldSelector to: aNewSelector in: aClassToRefactor

	self shouldNotImplement ! !

!RenameSelectorWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'HAW 17/Aug/2019, 3:01:51 pm (UTC)'!
from: anOldSelector to: aNewSelector inCategoriesAndHierarchyOf: aClass organizedBy: anOrganization

	self shouldNotImplement ! !

!RenameSelectorWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'HAW 17/Aug/2019, 3:02:17 pm (UTC)'!
from: anOldSelector to: aNewSelector inCategoryOf: aClass organizedBy: anOrganization

	self shouldNotImplement ! !

!RenameSelectorWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'HAW 17/Aug/2019, 3:02:39 pm (UTC)'!
from: anOldSelector to: aNewSelector inHierarchyOf: aClass

	self shouldNotImplement ! !

!RenameSelectorWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'HAW 17/Aug/2019, 3:02:51 pm (UTC)'!
from: anOldSelector to: aNewSelector inSystem: aSystem

	self shouldNotImplement ! !

!AddParameterWithActualScope methodsFor: 'initialization' stamp: 'HAW 17/Aug/2019, 6:29:04 pm (UTC)'!
initilaizeWithPossibleMessageSends: aShouldChangePossibleMessageSends

	shouldChangePossibleMessageSends := aShouldChangePossibleMessageSends ! !

!AddParameterWithActualScope methodsFor: 'rename senders - private' stamp: 'HAW 17/Aug/2019, 6:57:54 pm (UTC)'!
messageSendKeywordPositionsIn: aMethodNode

	^aMethodNode actualMessageSendKeywordPositionsOfAll: implementors at: index ifAbsent: [ #()] withPossibleMessageSends: shouldChangePossibleMessageSends.
	! !

!AddParameterWithActualScope methodsFor: 'rename senders - private' stamp: 'HAW 17/Aug/2019, 6:58:04 pm (UTC)'!
messageSendLastPositionIn: aMethodNode

	^aMethodNode actualMessageSendLastPositionsOfAll: implementors ifAbsent: [ #() ] withPossibleMessageSends: shouldChangePossibleMessageSends.
			! !

!AddParameterWithActualScope methodsFor: 'rename senders - private' stamp: 'HAW 14/Sep/2026, 9:06:31 pm (UTC)'!
sendRangesToReparenthesizeIn: aMethodNode

	^aMethodNode
		actualMessageSendRangesOfAll: implementors
		ifAbsent: [ #() ]
		withPossibleMessageSends: shouldChangePossibleMessageSends! !

!AddParameterWithActualScope class methodsFor: 'instance creation' stamp: 'HAW 17/Aug/2019, 7:25:24 pm (UTC)'!
named: aNewParameter
	at: anIndex
	initializedWith: aNewParameterValue
	using: aNewKeyword
	toKeywordSelector: anOldSelector
	implementors: implementorsCollection
	senders: sendersCollection
	withPossibleMessageSends: aShouldChangePossibleMessageSends

	self assertReceiverTypesOfAll: sendersCollection areIncludedInAllTypesOf: implementorsCollection.

	^(super
		named: aNewParameter
		at: anIndex
		initializedWith: aNewParameterValue
		using: aNewKeyword
		toKeywordSelector: anOldSelector
		implementors: implementorsCollection
		senders: sendersCollection) initilaizeWithPossibleMessageSends: aShouldChangePossibleMessageSends ! !

!AddParameterWithActualScope class methodsFor: 'instance creation' stamp: 'HAW 17/Aug/2019, 6:32:06 pm (UTC)'!
named: aNewParameter
	initializedWith: aNewParameterValue
	toUnarySelector: anOldSelector
	implementors: implementorsCollection
	senders: sendersCollection
 	withPossibleMessageSends: aShouldChangePossibleMessageSends

	self assertReceiverTypesOfAll: sendersCollection areIncludedInAllTypesOf: implementorsCollection.

	^(super
		named: aNewParameter
		initializedWith: aNewParameterValue
		toUnarySelector: anOldSelector
		implementors: implementorsCollection
		senders: sendersCollection) initilaizeWithPossibleMessageSends: aShouldChangePossibleMessageSends ! !

!AddParameterWithActualScope class methodsFor: 'instance creation' stamp: 'HAW 17/Aug/2019, 7:28:15 pm (UTC)'!
named: aNewParameter
	initializedWith: aNewParameterValue
	using: aNewKeyword
	toKeywordSelector: anOldSelector
	implementors: implementorsCollection
	senders: sendersCollection
 	withPossibleMessageSends: aShouldChangePossibleMessageSends

	^self
		named: aNewParameter
		at: anOldSelector numArgs + 1
		initializedWith: aNewParameterValue
		using: aNewKeyword
		toKeywordSelector: anOldSelector
		implementors: implementorsCollection
		senders: sendersCollection
	 	withPossibleMessageSends: aShouldChangePossibleMessageSends
! !

!AddParameterWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'HAW 17/Aug/2019, 7:29:01 pm (UTC)'!
named: aNewParameter
	at: anIndex
	initializedWith: aNewParameterValue
	using: aNewKeyword
	toKeywordSelector: anOldSelector
	implementors: implementorsCollection
	senders: sendersCollection

	self shouldNotImplement ! !

!AddParameterWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'HAW 17/Aug/2019, 7:29:30 pm (UTC)'!
named: aNewParameter
	initializedWith: aNewParameterValue
	toUnarySelector: anOldSelector
	implementors: implementorsCollection
	senders: sendersCollection

	self shouldNotImplement ! !

!AddParameterWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'HAW 17/Aug/2019, 7:28:37 pm (UTC)'!
named: aNewParameter
	initializedWith: aNewParameterValue
	using: aNewKeyword
	toKeywordSelector: anOldSelector
	implementors: implementorsCollection
	senders: sendersCollection

	self shouldNotImplement ! !

!RemoveParameterWithActualScope methodsFor: 'initialization' stamp: 'HAW 18/Aug/2019, 3:01:30 pm (UTC)'!
initilaizeWithPossibleMessageSends: aShouldChangePossibleMessageSends

	shouldChangePossibleMessageSends := aShouldChangePossibleMessageSends ! !

!RemoveParameterWithActualScope methodsFor: 'rename senders - private' stamp: 'HAW 18/Aug/2019, 3:13:12 pm (UTC)'!
keywordAndParameterPositionsIn: aMethodNode

	^aMethodNode
		actualMessageSendKeywordAndParameterPositionsOfAll: implementors
		at: parameterIndex
		of: oldSelector
		ifAbsent: [ #() ]
		withPossibleMessageSends: shouldChangePossibleMessageSends.
	! !

!RemoveParameterWithActualScope methodsFor: 'rename senders - private' stamp: 'HAW 14/Sep/2026, 9:06:31 pm (UTC)'!
sendRangesToReparenthesizeIn: aMethodNode

	^aMethodNode
		actualMessageSendRangesOfAll: implementors
		ifAbsent: [ #() ]
		withPossibleMessageSends: shouldChangePossibleMessageSends! !

!RemoveParameterWithActualScope class methodsFor: 'instance creation' stamp: 'HAW 2/Jan/2020, 3:11:32 am (UTC)'!
atIndex: aParameterIndex named: aParameterToRemove from: oldSelector implementors: implementorsCollection senders: sendersCollection withPossibleMessageSends: aShouldChangePossibleMessageSends

	self assertReceiverTypesOfAll: sendersCollection areIncludedInAllTypesOf: implementorsCollection.

	^(super atIndex: aParameterIndex named: aParameterToRemove from: oldSelector implementors: implementorsCollection senders: sendersCollection)
		initilaizeWithPossibleMessageSends: aShouldChangePossibleMessageSends ! !

!RemoveParameterWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'HAW 2/Jan/2020, 3:14:47 am (UTC)'!
atIndex: aParameterIndex named: aParameterToRemove from: oldSelector implementors: implementorsCollection senders: sendersCollection

	self shouldNotImplement ! !

!RemoveParameterWithActualScope class methodsFor: 'instance creation - invalidated' stamp: 'HAW 18/Aug/2019, 10:35:36 pm (UTC)'!
named: aParameterToRemove from: aMethod implementors: implementorsCollection senders: sendersCollection

	self shouldNotImplement ! !

!ExtractAsParameterWithActualScope class methodsFor: 'instance creation' stamp: 'HAW 3/Nov/2021, 10:10:06 pm (UTC)'!
addParameterClass

	^ AddParameterWithActualScope ! !

!ExtractAsParameterWithActualScope class methodsFor: 'instance creation' stamp: 'HAW 3/Nov/2021, 10:10:14 pm (UTC)'!
named: aNewParameter
	extractedFromAll: intervals
	at: aSourceMethod
	implementors: implementorsCollection
	senders: sendersCollection
	withPossibleMessageSends: aShouldChangePossibleMessageSends

	^self
		assertAndCreateNamed: aNewParameter
		extractedFromAll: intervals
		at: aSourceMethod
		implementors: implementorsCollection
		senders: sendersCollection
		creatingAddParameterWith: [ :sourceCodeToExtract |
			self addParameterClass
				named: aNewParameter
				initializedWith: sourceCodeToExtract
				toUnarySelector: aSourceMethod selector
				implementors: implementorsCollection
				senders: sendersCollection
				withPossibleMessageSends: aShouldChangePossibleMessageSends ]! !

!ExtractAsParameterWithActualScope class methodsFor: 'instance creation' stamp: 'HAW 3/Nov/2021, 10:10:25 pm (UTC)'!
named: aNewParameter
	extractedFromAll: intervals
	at: aNewKeywordIndex
	newKeyword: newKeyword
	at: aSourceMethod
	implementors: implementorsCollection
	senders: sendersCollection
	withPossibleMessageSends: aShouldChangePossibleMessageSends

	^self
		assertAndCreateNamed: aNewParameter
		extractedFromAll: intervals
		at: aSourceMethod
		implementors: implementorsCollection
		senders: sendersCollection
		creatingAddParameterWith: [ :sourceCodeToExtract |
			self addParameterClass
				named: aNewParameter
				at: aNewKeywordIndex
				initializedWith: sourceCodeToExtract
				using: newKeyword
				toKeywordSelector: aSourceMethod selector
				implementors: implementorsCollection
				senders: sendersCollection
				withPossibleMessageSends: aShouldChangePossibleMessageSends ]

! !

!InlineMethodWithActualScope class methodsFor: 'implementors and senders' stamp: 'FB 23/Aug/2022, 9:19:05 pm (UTC)'!
addActualImplementorsOf: aSelectorToInline forTypes: receiverTypes to: implementors
	andActualMessageSendsTo: messageSends inSystem: aSystem

	| actualImplementors actualSendersCollector |

	receiverTypes do: [ :aType |
		actualImplementors := (aSystem actualImplementorsOf: aSelectorToInline in: aType)
			collect: [ :anImplementor | anImplementor compiledMethodIfAbsent: [ anImplementor ]].
		implementors addAll: actualImplementors ].

	actualSendersCollector := MultiImplementorsActualMessageSendsCollector for: implementors.
	actualSendersCollector value.

	actualSendersCollector messageList do: [:aMethodNodeReference |
		"The message list contains a mix of dummy method references (that work as separator titles
		in the message list window), actual real method node references and possible senders"

	aMethodNodeReference isMessageListTitle
			ifTrue: [ | titleMessageNode |
				titleMessageNode := MessageNodeReference messageNode: nil selector: aMethodNodeReference selector
					class: aMethodNodeReference actualClass completeSourceRange: #().
				titleMessageNode stringVersion: aMethodNodeReference stringVersion.
				messageSends add: titleMessageNode
			]
			ifFalse: [ | messageNodeReferences |
				messageNodeReferences _ self findReferencesToSelector: aSelectorToInline in: aMethodNodeReference
					whenSentTo: receiverTypes.
				messageSends addAll: ((aMethodNodeReference isPossibleSender)
					ifTrue: [messageNodeReferences collect: [:messageNodeReference |
							messageNodeReference asPossibleMessageNodeReference ]]
					ifFalse: [messageNodeReferences])
				].
	].

	! !

!InlineMethodWithActualScope class methodsFor: 'implementors and senders' stamp: 'FB 24/Nov/2021, 11:43:07 pm (UTC)'!
addActualImplementorsOf: aSelectorToInline in: aPotentialClassToRefactor to: implementors
	andActualMessageSendsTo: messageSends inSystem: aSystem

	self
		addActualImplementorsOf: aSelectorToInline
		forTypes: { aPotentialClassToRefactor }
		to: implementors
		andActualMessageSendsTo: messageSends
		inSystem: aSystem ! !

!InlineMethodWithActualScope class methodsFor: 'implementors and senders' stamp: 'HAW 22/Dec/2026, 3:39:23 pm (UTC)'!
addActualImplementorsOf: aSelectorToInline sentTo: aLiveType to: implementors
	andActualMessageSendsTo: messageSends inSystem: aSystem

	self
		addActualImplementorsOf: aSelectorToInline
		forTypes: (aLiveType classesToRefactorImplementorsOf: aSelectorToInline)
		to: implementors
		andActualMessageSendsTo: messageSends
		inSystem: aSystem! !

!InlineMethodWithActualScope class methodsFor: 'implementors and senders' stamp: 'HAW 27/Jul/2023, 7:47:26 pm (UTC)'!
findReferencesToSelector: aSelectorToInline in: aMethodReference whenSentTo: receiverTypes

	| methodNode |

	methodNode := aMethodReference compiledMethod notOptimizedMethodNode.

	^(aMethodReference rangesOf: aSelectorToInline whenSendTo: receiverTypes)
		collect: [ :range | | messageNode completeSourceRange |

			messageNode := (methodNode parseNodesPathAt: range first
				ifAbsent: [self shouldNotHappen ]) first key.
			completeSourceRange := (methodNode completeSourceRangesOf: messageNode
				ifAbsent: [self shouldNotHappen]) detect: [:sourceRange | sourceRange includesAllOf: range].

			MessageNodeReference messageNode: messageNode
				selector: aMethodReference methodSymbol class: aMethodReference methodClass completeSourceRange: completeSourceRange
		].

	! !

!AddParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 6/Mar/2020, 1:02:41 am (UTC)'!
convertSendersToCompiledMethods

	self filterSenders ! !

!AddParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 17/Aug/2019, 11:20:59 pm (UTC)'!
createRefactoring

	^ self isActualScopeChoice
		ifTrue: [ self createRefactoringWithActualScope ]
		ifFalse: [ super createRefactoring ]! !

!AddParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 6/Mar/2020, 1:02:51 am (UTC)'!
createRefactoringWithActualScope

	oldSelector isUnary ifTrue: [ ^self createRefactoringWithActualScopeForUnarySelector].
	oldSelector isKeyword ifTrue: [ ^self createRefactoringWithActualScopeForKeywordSelector ].

	self error: 'oldSelector should be unary or keyword!!'
	! !

!AddParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 17/Aug/2019, 11:26:26 pm (UTC)'!
createRefactoringWithActualScopeForKeywordSelector

	^self refactoringClass
		named: newParameter
		at: parameterIndex
		initializedWith: newParameterValue
		using: newKeyword
		toKeywordSelector: oldSelector
		implementors: implementors
		senders: senders
		withPossibleMessageSends: self isWithPossibleMessageSends ! !

!AddParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 17/Aug/2019, 11:25:51 pm (UTC)'!
createRefactoringWithActualScopeForUnarySelector

	^self refactoringClass
		named: newParameter
		initializedWith: newParameterValue
		toUnarySelector: oldSelector
		implementors: implementors
		senders: senders
		withPossibleMessageSends: self isWithPossibleMessageSends! !

!AddParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 17/Aug/2019, 11:24:15 pm (UTC)'!
refactoringClass

	^self isActualScopeChoice
		ifTrue: [ AddParameterWithActualScope ]
		ifFalse: [ super refactoringClass ]! !

!AddParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 17/Aug/2019, 11:20:59 pm (UTC)'!
valueHandlingRefactoringExceptions: aBlock

	^super valueHandlingRefactoringExceptions: [ aBlock
		on: CanNotChangeSelectorWithNotIncludedTypes
		do: [ :anError | self handleCanNotChangeSelectorWithNotIncludedTypes: anError ]]! !

!AddParameterWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 31/Dec/2019, 6:16:18 pm (UTC)'!
calculateImplementorsAndSenders

	self isActualScopeChoice
		ifTrue: [ self actualImplementorsAndSenders ]
		ifFalse: [ super calculateImplementorsAndSenders ]! !

!AddParameterWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 17/Aug/2019, 11:39:46 pm (UTC)'!
messageNode

	^messageNode ! !

!AddParameterWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 17/Aug/2019, 11:20:59 pm (UTC)'!
openChangeSelectorSendersStepWindow

	self isActualScopeChoice
		ifTrue: [ ChangeSelectorSendersStepWindow openForActualScopeFrom: self ]
		ifFalse: [ super openChangeSelectorSendersStepWindow ]

	! !

!AddParameterWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 17/Aug/2019, 11:45:55 pm (UTC)'!
scopeOptionLabels

	^super scopeOptionLabels, self actualScopeOptionLabels! !

!AddParameterWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 17/Aug/2019, 11:39:54 pm (UTC)'!
selectedSelector

	^selectedSelector ! !

!AddParameterWithActualScopeApplier methodsFor: 'initialization' stamp: 'HAW 18/Aug/2019, 1:19:31 am (UTC)'!
createSenders

	^OrderedCollection new.
! !

!AddParameterWithActualScopeApplier methodsFor: 'initialization' stamp: 'HAW 17/Aug/2019, 11:20:59 pm (UTC)'!
initializeOf: aMessageNode at: aSelectedSelector

	messageNode := aMessageNode.
	selectedSelector := aSelectedSelector.
! !

!AddParameterWithActualScopeApplier class methodsFor: 'instance creation' stamp: 'HAW 2/Jan/2020, 3:05:01 am (UTC)'!
on: aMessageNode createAndValueHandlingExceptionsOn: aModel in: aSelectedClass at: aSelectedSelector

	^self createAndValueHandlingExceptions: [ self on: aModel of: aMessageNode in: aSelectedClass at: aSelectedSelector ]! !

!AddParameterWithActualScopeApplier class methodsFor: 'instance creation' stamp: 'HAW 18/Aug/2019, 11:38:05 pm (UTC)'!
on: aModel of: aMessageNode in: aSelectedClass at: aSelectedSelector

	^(self on: aModel for: aMessageNode selector key in: aSelectedClass) initializeOf: aMessageNode at: aSelectedSelector ! !

!ExtractAsParameterWithActualScopeApplier methodsFor: 'initialization' stamp: 'HAW 3/Nov/2021, 9:53:18 pm (UTC)'!
initializeInterval: anInterval

	interval := anInterval.

	self initializeIntervals.! !

!ExtractAsParameterWithActualScopeApplier methodsFor: 'initialization' stamp: 'HAW 3/Nov/2021, 9:53:53 pm (UTC)'!
initializeIntervals

	intervals := self refactoringClass intervalsForEquivalentExpressionIn: selectedClass >> oldSelector at: interval.! !

!ExtractAsParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 3/Nov/2021, 10:28:40 pm (UTC)'!
createRefactoringForKeywordSelector

	^self refactoringClass
		named: newParameter
		extractedFromAll:  intervals
		at:  parameterIndex
		newKeyword:  newKeyword
		at: selectedClass >> oldSelector
		implementors: implementors
		senders: senders ! !

!ExtractAsParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 3/Nov/2021, 10:30:02 pm (UTC)'!
createRefactoringForUnarySelector

	^self refactoringClass
		named: newParameter
		extractedFromAll: intervals
		at: selectedClass >> oldSelector
		implementors: implementors
		senders: senders ! !

!ExtractAsParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 3/Nov/2021, 9:58:49 pm (UTC)'!
createRefactoringWithActualScopeForKeywordSelector

	^self refactoringClass
		named: newParameter
		extractedFromAll:  intervals
		at:  parameterIndex
		newKeyword:  newKeyword
		at: selectedClass >> oldSelector
		implementors: implementors
		senders: senders
		withPossibleMessageSends: self isWithPossibleMessageSends ! !

!ExtractAsParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 3/Nov/2021, 9:56:41 pm (UTC)'!
createRefactoringWithActualScopeForUnarySelector

	^self refactoringClass
		named: newParameter
		extractedFromAll: intervals
		at: selectedClass >> oldSelector
		implementors: implementors
		senders: senders
		withPossibleMessageSends: self isWithPossibleMessageSends
		! !

!ExtractAsParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 3/Nov/2021, 9:57:38 pm (UTC)'!
refactoringClass

	^self isActualScopeChoice
		ifTrue: [ ExtractAsParameterWithActualScope ]
		ifFalse: [ ExtractAsParameter ]! !

!ExtractAsParameterWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 3/Nov/2021, 10:04:26 pm (UTC)'!
askNewParameterValue! !

!ExtractAsParameterWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 3/Nov/2021, 10:34:01 pm (UTC)'!
askToReplaceAll

	"This is repeated with ExtractAsParameter. A better way to solve this should be look for - Hernan"

	| extractAll |

	extractAll := PopUpMenu
		confirm: 'Do you want to extract all occurrences?'
		trueChoice: 'Yes, extract all occurrences'
		falseChoice: 'No, extract only the selected one'.

	extractAll ifFalse: [ intervals := { interval } ].! !

!ExtractAsParameterWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 3/Nov/2021, 10:21:23 pm (UTC)'!
requestRefactoringParameters

	intervals size > 1 ifTrue: [ self askToReplaceAll ].

	super requestRefactoringParameters.! !

!ExtractAsParameterWithActualScopeApplier class methodsFor: 'instance creation' stamp: 'HAW 3/Nov/2021, 9:44:43 pm (UTC)'!
from: anInterval on: aModel for: anOldSelector in: aClassToRefactor

	ExtractAsParameterWithActualScope assertCanExtractedFromAll: { anInterval } for: aClassToRefactor >> anOldSelector.

	^(self on: aModel for: anOldSelector in: aClassToRefactor) initializeInterval: anInterval ! !

!ChangeKeywordsSelectorOrderWithActualScopeApplier methodsFor: 'initialization' stamp: 'JEC 16/Nov/2025, 1:21:58 pm (UTC)'!
createSenders

	^OrderedCollection new.
! !

!ChangeKeywordsSelectorOrderWithActualScopeApplier methodsFor: 'initialization' stamp: 'JEC 16/Nov/2025, 1:22:05 pm (UTC)'!
initializeOf: aMessageNode at: aSelectedSelector

	messageNode := aMessageNode.
	selectedSelector := aSelectedSelector.
! !

!ChangeKeywordsSelectorOrderWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'JEC 16/Nov/2025, 1:22:20 pm (UTC)'!
convertSendersToCompiledMethods

	self filterSenders ! !

!ChangeKeywordsSelectorOrderWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'JEC 16/Nov/2025, 1:22:24 pm (UTC)'!
createRefactoring

	^ self isActualScopeChoice
		ifTrue: [ self createRefactoringWithActualScope ]
		ifFalse: [ super createRefactoring ]! !

!ChangeKeywordsSelectorOrderWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'JEC 16/Nov/2025, 1:22:29 pm (UTC)'!
createRefactoringWithActualScope

	^self refactoringClass
		from: oldSelector
		to: newSelector
		implementors: implementors
		senders: senders
		withPossibleMessageSends: self isWithPossibleMessageSends ! !

!ChangeKeywordsSelectorOrderWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'JEC 16/Nov/2025, 2:21:01 pm (UTC)'!
refactoringClass

	^self isActualScopeChoice
		ifTrue: [ ChangeKeywordsSelectorOrderWithActualScope ]
		ifFalse: [ super refactoringClass ]! !

!ChangeKeywordsSelectorOrderWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'JEC 16/Nov/2025, 1:22:39 pm (UTC)'!
valueHandlingRefactoringExceptions: aBlock

	^super valueHandlingRefactoringExceptions: [ aBlock
		on: CanNotChangeSelectorWithNotIncludedTypes
		do: [ :anError | self handleCanNotChangeSelectorWithNotIncludedTypes: anError ]]! !

!ChangeKeywordsSelectorOrderWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'JEC 16/Nov/2025, 1:22:56 pm (UTC)'!
calculateImplementorsAndSenders

	self isActualScopeChoice
		ifTrue: [ self actualImplementorsAndSenders ]
		ifFalse: [ super calculateImplementorsAndSenders ]! !

!ChangeKeywordsSelectorOrderWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'JEC 16/Nov/2025, 1:23:00 pm (UTC)'!
messageNode

	^messageNode ! !

!ChangeKeywordsSelectorOrderWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'JEC 16/Nov/2025, 1:23:04 pm (UTC)'!
openChangeSelectorSendersStepWindow

	self isActualScopeChoice
		ifTrue: [ ChangeSelectorSendersStepWindow openForActualScopeFrom: self ]
		ifFalse: [ super openChangeSelectorSendersStepWindow ]

	! !

!ChangeKeywordsSelectorOrderWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'JEC 16/Nov/2025, 1:23:09 pm (UTC)'!
scopeOptionLabels

	^super scopeOptionLabels, self actualScopeOptionLabels! !

!ChangeKeywordsSelectorOrderWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'JEC 16/Nov/2025, 1:23:14 pm (UTC)'!
selectedSelector

	^selectedSelector ! !

!RenameSelectorWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 6/Mar/2020, 1:00:13 am (UTC)'!
convertSendersToCompiledMethods

	self filterSenders ! !

!RenameSelectorWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 4/Apr/2019, 11:28:23 am (UTC)'!
createRefactoring

	^ self isActualScopeChoice
		ifTrue: [ self createRefactoringWithActualScope ]
		ifFalse: [ super createRefactoring ]! !

!RenameSelectorWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 6/Mar/2020, 1:00:46 am (UTC)'!
createRefactoringWithActualScope

	^self refactoringClass
		from: oldSelector
		to: newSelector
		implementors: implementors
		senders: senders
		withPossibleMessageSends: self isWithPossibleMessageSends ! !

!RenameSelectorWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 4/Apr/2019, 11:30:41 am (UTC)'!
refactoringClass

	^self isActualScopeChoice
		ifTrue: [ RenameSelectorWithActualScope ]
		ifFalse: [ super refactoringClass ]! !

!RenameSelectorWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 14/Mar/2019, 9:55:21 pm (UTC)'!
valueHandlingRefactoringExceptions: aBlock

	^super valueHandlingRefactoringExceptions: [ aBlock
		on: CanNotChangeSelectorWithNotIncludedTypes
		do: [ :anError | self handleCanNotChangeSelectorWithNotIncludedTypes: anError ]]! !

!RenameSelectorWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 31/Dec/2019, 6:16:26 pm (UTC)'!
calculateImplementorsAndSenders

	self isActualScopeChoice
		ifTrue: [ self actualImplementorsAndSenders ]
		ifFalse: [ super calculateImplementorsAndSenders ]! !

!RenameSelectorWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 17/Aug/2019, 11:40:27 pm (UTC)'!
messageNode

	^messageNode ! !

!RenameSelectorWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 17/Aug/2019, 2:16:30 pm (UTC)'!
openChangeSelectorSendersStepWindow

	self isActualScopeChoice
		ifTrue: [ ChangeSelectorSendersStepWindow openForActualScopeFrom: self ]
		ifFalse: [ super openChangeSelectorSendersStepWindow ]

	! !

!RenameSelectorWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 17/Aug/2019, 11:46:28 pm (UTC)'!
scopeOptionLabels

	^super scopeOptionLabels, self actualScopeOptionLabels! !

!RenameSelectorWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 17/Aug/2019, 11:40:35 pm (UTC)'!
selectedSelector

	^selectedSelector ! !

!RenameSelectorWithActualScopeApplier methodsFor: 'initialization' stamp: 'HAW 18/Aug/2019, 2:52:19 am (UTC)'!
createSenders

	^OrderedCollection new.
! !

!RenameSelectorWithActualScopeApplier methodsFor: 'initialization' stamp: 'HAW 15/Mar/2019, 7:27:27 pm (UTC)'!
initializeOf: aMessageNode at: aSelectedSelector

	messageNode := aMessageNode.
	selectedSelector := aSelectedSelector.
! !

!RenameSelectorWithActualScopeApplier class methodsFor: 'instance creation' stamp: 'HAW 2/Jan/2020, 3:05:29 am (UTC)'!
on: aMessageNode createAndValueHandlingExceptionsOn: aModel in: aSelectedClass at: aSelectedSelector

	^self createAndValueHandlingExceptions: [ self on: aModel of: aMessageNode in: aSelectedClass at: aSelectedSelector ]! !

!RenameSelectorWithActualScopeApplier class methodsFor: 'instance creation' stamp: 'HAW 18/Aug/2019, 11:37:55 pm (UTC)'!
on: aModel of: aMessageNode in: aSelectedClass at: aSelectedSelector

	^(self on: aModel for: aMessageNode selector key in: aSelectedClass) initializeOf: aMessageNode at: aSelectedSelector ! !

!MoveToInstanceOrClassMethodWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 16/Sep/2026, 11:25:12 am (UTC)'!
calculateImplementorsAndSenders

	self isActualScopeChoice
		ifTrue: [ self actualImplementorsAndSenders ]
		ifFalse: [ super calculateImplementorsAndSenders ]! !

!MoveToInstanceOrClassMethodWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 16/Sep/2026, 11:25:12 am (UTC)'!
messageNode

	^nil! !

!MoveToInstanceOrClassMethodWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 16/Sep/2026, 11:25:12 am (UTC)'!
openChangeSelectorSendersStepWindow

	self isActualScopeChoice
		ifTrue: [ ChangeSelectorSendersStepWindow openForActualScopeFrom: self ]
		ifFalse: [ super openChangeSelectorSendersStepWindow ]! !

!MoveToInstanceOrClassMethodWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 16/Sep/2026, 12:02:22 am (UTC)'!
scopeOptionLabels

	^super scopeOptionLabels , self actualScopeOptionLabels! !

!MoveToInstanceOrClassMethodWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 16/Sep/2026, 11:25:12 am (UTC)'!
selectedSelector

	^oldSelector! !

!MoveToInstanceOrClassMethodWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 16/Sep/2026, 11:25:12 am (UTC)'!
convertSendersToCompiledMethods

	self filterSenders! !

!MoveToInstanceOrClassMethodWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 16/Sep/2026, 11:25:12 am (UTC)'!
createRefactoring

	^self isActualScopeChoice
		ifTrue: [ self createRefactoringWithActualScope ]
		ifFalse: [ super createRefactoring ]! !

!MoveToInstanceOrClassMethodWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 16/Sep/2026, 11:25:12 am (UTC)'!
createRefactoringWithActualScope

	^self refactoringClass
		for: self methodToMove
		implementors: implementors
		senders: senders
		withPossibleMessageSends: self isWithPossibleMessageSends! !

!MoveToInstanceOrClassMethodWithActualScopeApplier methodsFor: 'initialization' stamp: 'HAW 16/Sep/2026, 11:25:12 am (UTC)'!
createSenders

	^OrderedCollection new! !

!RemoveParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 6/Mar/2020, 1:04:07 am (UTC)'!
convertSendersToCompiledMethods

	self filterSenders ! !

!RemoveParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 18/Aug/2019, 10:39:24 pm (UTC)'!
createRefactoring

	^ self isActualScopeChoice
		ifTrue: [ self createRefactoringWithActualScope ]
		ifFalse: [ super createRefactoring ]! !

!RemoveParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 6/Mar/2020, 1:04:05 am (UTC)'!
createRefactoringWithActualScope

	^self refactoringClass
		atIndex: parameterToRemoveIndex
		named: parameterToRemoveName
		from: oldSelector
		implementors: implementors
		senders: senders
		withPossibleMessageSends: self isWithPossibleMessageSends.! !

!RemoveParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 18/Aug/2019, 10:41:32 pm (UTC)'!
refactoringClass

	^self isActualScopeChoice
		ifTrue: [ RemoveParameterWithActualScope ]
		ifFalse: [ super refactoringClass ]! !

!RemoveParameterWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 18/Aug/2019, 10:39:24 pm (UTC)'!
valueHandlingRefactoringExceptions: aBlock

	^super valueHandlingRefactoringExceptions: [ aBlock
		on: CanNotChangeSelectorWithNotIncludedTypes
		do: [ :anError | self handleCanNotChangeSelectorWithNotIncludedTypes: anError ]]! !

!RemoveParameterWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 31/Dec/2019, 6:16:22 pm (UTC)'!
calculateImplementorsAndSenders

	self isActualScopeChoice
		ifTrue: [ self actualImplementorsAndSenders ]
		ifFalse: [ super calculateImplementorsAndSenders ]! !

!RemoveParameterWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 18/Aug/2019, 10:39:24 pm (UTC)'!
messageNode

	^messageNode ! !

!RemoveParameterWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 18/Aug/2019, 10:39:24 pm (UTC)'!
openChangeSelectorSendersStepWindow

	self isActualScopeChoice
		ifTrue: [ ChangeSelectorSendersStepWindow openForActualScopeFrom: self ]
		ifFalse: [ super openChangeSelectorSendersStepWindow ]

	! !

!RemoveParameterWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 18/Aug/2019, 10:39:24 pm (UTC)'!
scopeOptionLabels

	^super scopeOptionLabels, self actualScopeOptionLabels! !

!RemoveParameterWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 18/Aug/2019, 10:39:24 pm (UTC)'!
selectedSelector

	^selectedSelector ! !

!RemoveParameterWithActualScopeApplier methodsFor: 'initialization' stamp: 'HAW 18/Aug/2019, 10:39:24 pm (UTC)'!
createSenders

	^OrderedCollection new.
! !

!RemoveParameterWithActualScopeApplier methodsFor: 'initialization' stamp: 'HAW 18/Aug/2019, 10:39:24 pm (UTC)'!
initializeOf: aMessageNode at: aSelectedSelector

	messageNode := aMessageNode.
	selectedSelector := aSelectedSelector.
! !

!RemoveParameterWithActualScopeApplier class methodsFor: 'instance creation' stamp: 'HAW 2/Jan/2020, 3:05:18 am (UTC)'!
on: aMessageNode createAndValueHandlingExceptionsOn: aModel in: aSelectedClass at: aSelectedSelector

	^self createAndValueHandlingExceptions: [ self on: aModel of: aMessageNode in: aSelectedClass at: aSelectedSelector ]! !

!RemoveParameterWithActualScopeApplier class methodsFor: 'instance creation' stamp: 'HAW 18/Aug/2019, 10:39:25 pm (UTC)'!
on: aModel of: aMessageNode in: aSelectedClass at: aSelectedSelector

	^(self on: aModel for: aMessageNode selector key in: aSelectedClass) initializeOf: aMessageNode at: aSelectedSelector ! !

!InlineMethodWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'FB 24/Nov/2021, 11:09:34 pm (UTC)'!
refactoringClass

	^self isActualScopeChoice
		ifTrue: [ InlineMethodWithActualScope ]
		ifFalse: [ super refactoringClass ]! !

!InlineMethodWithActualScopeApplier methodsFor: 'refactoring - creation' stamp: 'HAW 14/May/2025, 2:53:03 pm (UTC)'!
valueHandlingRefactoringExceptions: aBlock
	"TODO: change?"

	^super valueHandlingRefactoringExceptions: [
		aBlock
			on: CanNotChangeSelectorWithNotIncludedTypes
			do: [ :anError | self handleCanNotChangeSelectorWithNotIncludedTypes: anError ]]! !

!InlineMethodWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 22/Dec/2026, 3:39:23 pm (UTC)'!
actualImplementorsAndMessageSends

	self isOnMessageSend
		ifTrue: [ self actualImplementorsAndMessageSendsWhenOnMessageSend ]
		ifFalse: [ self actualImplementorsAndMessageSendsWhenNotOnMessageSend ].
	self filterSenders! !

!InlineMethodWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 22/Dec/2026, 3:39:23 pm (UTC)'!
actualImplementorsAndMessageSendsWhenNotOnMessageSend

	self refactoringClass
		addActualImplementorsOf: selectorToInline
		in: selectedClass
		to: self collectionToAddimplementorsTo
		andActualMessageSendsTo: self collectionToAddSendersTo
		inSystem: Smalltalk! !

!InlineMethodWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 22/Dec/2026, 3:39:23 pm (UTC)'!
actualImplementorsAndMessageSendsWhenOnMessageSend

	| incompleteTypeInfo receiverLiveType |

	incompleteTypeInfo := Set new.
	receiverLiveType := triggeringMessageSend messageNode receiverOrCascadeReceiver
		liveTypeIn: triggeringMessageSend compiledMethod
		addingIncompleteTypeInfoTo: incompleteTypeInfo.

	receiverLiveType classes isEmpty ifTrue: [ self canNotRefactorWithoutTypeInfo ].
	incompleteTypeInfo notEmpty ifTrue: [ self canNotRefactorWithIncompleteTypeInfo ].

	self refactoringClass
		addActualImplementorsOf: selectorToInline
		sentTo: receiverLiveType
		to: self collectionToAddimplementorsTo
		andActualMessageSendsTo: self collectionToAddSendersTo
		inSystem: Smalltalk! !

!InlineMethodWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 25/Sep/2026, 7:42:49 pm (UTC)'!
calculateImplementorsAndSenders

	self isActualScopeChoice
		ifTrue: [ self actualImplementorsAndMessageSends ]
		ifFalse: [ super calculateImplementorsAndSenders ]! !

!InlineMethodWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'FB 19/Mar/2022, 10:45:55 pm (UTC)'!
createAndApplyRefactoring

	self filterSenders.
	super createAndApplyRefactoring.! !

!InlineMethodWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 25/Sep/2026, 7:43:37 pm (UTC)'!
filterSenders

	"A send in a method that is no longer there names nothing to change, and one LiveTyping could
	only guess at is kept only when the actual and possible scope was chosen"

	messageSends := messageSends select: [ :aMessageSend |
		aMessageSend methodReference isValid
			and: [ self isActualAndPossibleScopeChoice or: [ aMessageSend isPossibleMessageSend not ]]]! !

!InlineMethodWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 14/May/2025, 2:55:16 pm (UTC)'!
isActualAndPossibleScopeChoice

	^scopeChoice = 6
	! !

!InlineMethodWithActualScopeApplier methodsFor: 'refactoring - parameters request' stamp: 'HAW 14/May/2025, 2:50:23 pm (UTC)'!
scopeOptionLabels

	^super scopeOptionLabels, self actualScopeOptionLabels.! !

!InlineMethodWithActualScopeApplier class methodsFor: 'instance creation' stamp: 'FB 13/Mar/2022, 8:48:46 pm (UTC)'!
initialize

	RefactoringApplier
		registerInlineMethodApplier: InlineMethodWithActualScopeApplier.! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 3:27:10 pm (UTC)'!
assertTypesAreCollectedCorrectlyFor: anInstVarTypeInfoCreator

	| root sibling1 sibling2 ivrootTypeInfo |

	self initializeHierarchyForTestingInstanceVariablesTypes.

	root := TypeInfoRootTestClass new.
	sibling1 := TypeInfoSibling1TestClass new.
	sibling2 := TypeInfoSibling2TestClass new.

	root ivroot: 1/2.
	sibling1 ivroot: 1.
	sibling2 ivroot: 1.0.

	ivrootTypeInfo := anInstVarTypeInfoCreator value.

	self assert: 3 equals: ivrootTypeInfo typesSize.
	self assert: (ivrootTypeInfo typesIncludes: (1/2) class).
	self assert: (ivrootTypeInfo typesIncludes: 1 class).
	self assert: (ivrootTypeInfo typesIncludes: 1.0 class)! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 3:32:03 pm (UTC)'!
test01TypeCollectionOfInstanceVariableDefinedInLeafClassDoesNotTraverseHierarchy

	| sibling1 ivsibling1TypeInfo |

	self initializeHierarchyForTestingInstanceVariablesTypes.
	ivsibling1TypeInfo := TypeInfoSibling1TestClass instanceVariablesTypes typeInfoOf: 'ivsibling1'.

	sibling1 := TypeInfoSibling1TestClass new.
	sibling1 ivsibling1: 1.

	self assert: 1 equals: ivsibling1TypeInfo typesSize.
	self assert: (ivsibling1TypeInfo typesIncludes: 1 class)! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 10/Aug/2019, 2:53:23 pm (UTC)'!
test02TypeCollectionIncludesSubclasses

	| root sibling1 sibling2 ivrootTypeInfo |

	self initializeHierarchyForTestingInstanceVariablesTypes.

	root := TypeInfoRootTestClass new.
	sibling1 := TypeInfoSibling1TestClass new.
	sibling2 := TypeInfoSibling2TestClass new.

	root ivroot: 1/2.
	sibling1 ivroot: 1.
	sibling2 ivroot: 1.0.

	ivrootTypeInfo := TypeInfoRootTestClass instanceVariablesTypes typeInfoOf: 'ivroot'.

	self assert: 3 equals: ivrootTypeInfo typesSize.
	self assert: (ivrootTypeInfo typesIncludes: (1/2) class).
	self assert: (ivrootTypeInfo typesIncludes: 1 class).
	self assert: (ivrootTypeInfo typesIncludes: 1.0 class)	! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 10/Aug/2019, 2:54:36 pm (UTC)'!
test03TypeCollectionDoesNotIncludeSuperclassesAndSiblings

	| root sibling1 sibling2 ivrootTypeInfo |

	self initializeHierarchyForTestingInstanceVariablesTypes.

	root := TypeInfoRootTestClass new.
	sibling1 := TypeInfoSibling1TestClass new.
	sibling2 := TypeInfoSibling2TestClass new.

	root ivroot: 1/2.
	sibling1 ivroot: 1.
	sibling2 ivroot: 1.0.

	ivrootTypeInfo :=  TypeInfoSibling1TestClass instanceVariablesTypes typeInfoOf: 'ivroot'.

	self assert: 1 equals: ivrootTypeInfo typesSize.
	self assert: (ivrootTypeInfo typesIncludes: 1 class).
! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 3:34:47 pm (UTC)'!
test05TypeCollectionIncludesAllSubclasses

	| root sibling1 sibling2 ivrootInRootTypeInfo |

	self initializeHierarchyForTestingInstanceVariablesTypes.
	ivrootInRootTypeInfo := TypeInfoRootTestClass instanceVariablesTypes typeInfoOf: 'ivroot'.

	root := TypeInfoRootTestClass new.
	sibling1 := TypeInfoSibling1TestClass new.
	sibling2 := TypeInfoSibling2TestClass new.

	root ivroot: 1/2.
	root ivroot: 1.
	sibling1 ivroot: 1.
	sibling1 ivroot: 1.0.
	sibling2 ivroot: 1.0.
	sibling2 ivroot: 1/2.

	self assert: 3 equals: ivrootInRootTypeInfo typesSize.
	self assert: (ivrootInRootTypeInfo typesIncludes: (1/2) class).
	self assert: (ivrootInRootTypeInfo typesIncludes: 1 class).
	self assert: (ivrootInRootTypeInfo typesIncludes: 1.0 class)! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 3:41:56 pm (UTC)'!
test06IsNotMegamorphicIfTypesSizeIsLessToTheMaxOfWithAllSubclassesRawTypesSize

	| root ivrootInRootTypeInfo |

	self initializeHierarchyForTestingInstanceVariablesTypes.
	ivrootInRootTypeInfo := TypeInfoRootTestClass instanceVariablesTypes typeInfoOf: 'ivroot'.

	root := TypeInfoRootTestClass new.

	root ivroot: 1/2.
	root ivroot: 1.

	self deny: ivrootInRootTypeInfo isMegamorphic ! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 3:42:16 pm (UTC)'!
test07IsMegamorphicIfTypesSizeIsEqualToTheMaxOfWithAllSubclassesRawTypesSize

	| sibling1 ivrootInRootTypeInfo |

	self initializeHierarchyForTestingInstanceVariablesTypes.
	ivrootInRootTypeInfo := TypeInfoRootTestClass instanceVariablesTypes typeInfoOf: 'ivroot'.

	sibling1 := TypeInfoSibling1TestClass new.

	sibling1 ivroot: 1/2.
	sibling1 ivroot: 1.
	sibling1 ivroot: 1.0.

	self assert: ivrootInRootTypeInfo isMegamorphic.! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 3:49:21 pm (UTC)'!
test08IsNotMegamorphicIfDoesNotFillRawTypesForLocalTypeInfo

	| root sibling1 ivrootInRootTypeInfo ivrootInSibling1TypeInfo |

	self initializeHierarchyForTestingInstanceVariablesTypes.
	ivrootInRootTypeInfo := TypeInfoRootTestClass instanceVariablesTypes localTypeInfoOf: 'ivroot'.
	ivrootInSibling1TypeInfo := TypeInfoSibling1TestClass instanceVariablesTypes localTypeInfoOf: 'ivroot'.

	root := TypeInfoRootTestClass new.
	sibling1 := TypeInfoSibling1TestClass new.

	root ivroot: 1.0.
	sibling1 ivroot: 1/2.
	sibling1 ivroot: 1.

	self deny: ivrootInRootTypeInfo isMegamorphic.
	self deny: ivrootInSibling1TypeInfo isMegamorphic.! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 3:53:03 pm (UTC)'!
test09IsMegamorphicIfFillsRawTypesOfDefiningClassForLocalTypeInfo

	| root sibling1 ivrootInRootTypeInfo ivrootInSibling1TypeInfo |

	self initializeHierarchyForTestingInstanceVariablesTypes.
	ivrootInRootTypeInfo := TypeInfoRootTestClass instanceVariablesTypes localTypeInfoOf: 'ivroot'.
	ivrootInSibling1TypeInfo := TypeInfoSibling1TestClass instanceVariablesTypes localTypeInfoOf: 'ivroot'.

	root := TypeInfoRootTestClass new.
	sibling1 := TypeInfoSibling1TestClass new.

	root ivroot: 1.0.
	root ivroot: 1.
	sibling1 ivroot: 1/2.
	sibling1 ivroot: 1.

	self assert: ivrootInRootTypeInfo isMegamorphic.
	self deny: ivrootInSibling1TypeInfo isMegamorphic.! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 3:53:31 pm (UTC)'!
test10IsMegamorphicIfFillsRawTypesOfNotDefiningClassForLocalTypeInfo

	| root sibling1 ivrootInRootTypeInfo ivrootInSibling1TypeInfo |

	self initializeHierarchyForTestingInstanceVariablesTypes.
	ivrootInRootTypeInfo := TypeInfoRootTestClass instanceVariablesTypes localTypeInfoOf: 'ivroot'.
	ivrootInSibling1TypeInfo := TypeInfoSibling1TestClass instanceVariablesTypes localTypeInfoOf: 'ivroot'.

	root := TypeInfoRootTestClass new.
	sibling1 := TypeInfoSibling1TestClass new.

	root ivroot: 1.0.
	sibling1 ivroot: 1/2.
	sibling1 ivroot: 1.
	sibling1 ivroot: 1.0.

	self deny: ivrootInRootTypeInfo isMegamorphic.
	self assert: ivrootInSibling1TypeInfo isMegamorphic.! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 10/Aug/2019, 2:56:34 pm (UTC)'!
test11IsTypesEmptyOfNonLocalTypeInfoTakesCareOfHierarchy

	| root ivrootInRootTypeInfo ivrootInSibling1TypeInfo |

	self initializeHierarchyForTestingInstanceVariablesTypes.
	ivrootInRootTypeInfo := TypeInfoRootTestClass instanceVariablesTypes typeInfoOf: 'ivroot'.
	ivrootInSibling1TypeInfo := TypeInfoSibling1TestClass instanceVariablesTypes typeInfoOf: 'ivroot'.

	root := TypeInfoRootTestClass new.

	root ivroot: 1.0.

	self deny: ivrootInRootTypeInfo isTypesEmpty.
	self assert: ivrootInSibling1TypeInfo isTypesEmpty.! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 3:57:28 pm (UTC)'!
test12IsTypesEmptyForLocalTypeInfoOnlyCheckOnLocalRawTypes

	| root ivrootInRootTypeInfo ivrootInSibling1TypeInfo |

	self initializeHierarchyForTestingInstanceVariablesTypes.
	ivrootInRootTypeInfo := TypeInfoRootTestClass instanceVariablesTypes typeInfoOf: 'ivroot'.
	ivrootInSibling1TypeInfo := TypeInfoSibling1TestClass instanceVariablesTypes localTypeInfoOf: 'ivroot'.

	root := TypeInfoRootTestClass new.

	root ivroot: 1.0.

	self deny: ivrootInRootTypeInfo isTypesEmpty.
	self assert: ivrootInSibling1TypeInfo isTypesEmpty.! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 3/Apr/2025, 11:34:21 pm (UTC)'!
test13RemovingAClassRemovesItAndItsClassFromInstanceVariableRawTypes

	| classToRemove typeInfo |

	classToRemove := self createClassNamed: #LiveTypingClassToBeRemoved.
	self class initializeInstanceVariablesRawTypes.
	iv1 := classToRemove new.
	iv1 := classToRemove.

	typeInfo := self class typeInfoOfInstanceVariableNamed: 'iv1'.

	self assert: typeInfo typesSize equals: 2.
	self assert: (typeInfo typesIncludes: classToRemove).
	self assert: (typeInfo typesIncludes: classToRemove class).

	classToRemove removeFromSystem.

	self assert: typeInfo isTypesEmpty ! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 16/Jul/2019, 11:29:11 pm (UTC)'!
test14InstVarAtPutKeepTypeInfo

	| types |

	self class initializeInstanceVariablesRawTypes.
	self instVarAt: (self class indexOfInstanceVariable: 'iv1') put: 10.

	types := self class typesOfInstanceVariableNamed: 'iv1'.

	self assert: 1 equals: types size.
	self assert: (types includes: SmallInteger)! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 10:28:57 pm (UTC)'!
test15LiveTypeOfInstanceVariableNamedIsTheLiveTypeOfItsTypes

	self class initializeInstanceVariablesRawTypes.
	iv1 := 10.

	self assert: (self class liveTypeOfInstanceVariableNamed: 'iv1') printString equals: '<SmallInteger>'! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 10:29:43 pm (UTC)'!
test16LiveTypeOfAnInstanceVariableTheClassDoesNotDefineIsTheValueOfTheAbsentBlock

	self
		assert: (self class liveTypeOfInstanceVariableNamed: 'notDefined' ifAbsent: [ 'absent' ])
		equals: 'absent'! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 10:30:27 pm (UTC)'!
test17LiveTypeOfAnInstanceVariableOfAMethodIsTheOneOfItsClass

	| method |

	self class initializeInstanceVariablesRawTypes.
	iv1 := 10.
	method := self class >> #test17LiveTypeOfAnInstanceVariableOfAMethodIsTheOneOfItsClass.

	self assert: (method liveTypeOfInstanceVariableNamed: 'iv1') printString equals: '<SmallInteger>'! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 28/Dec/2026, 9:41:11 pm (UTC)'!
test18IncludesNilOfNonLocalTypeInfoTakesCareOfHierarchy

	| sibling rootTypeInfo |

	self initializeHierarchyForTestingInstanceVariablesTypes.
	rootTypeInfo := TypeInfoRootTestClass instanceVariablesTypes typeInfoOf: 'ivroot'.

	sibling := TypeInfoSibling1TestClass new.

	sibling ivroot: nil.

	self assert: rootTypeInfo includesNil! !

!InstanceVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 28/Dec/2026, 9:41:49 pm (UTC)'!
test19IncludesNilForLocalTypeInfoOnlyChecksOnLocalRawTypes

	| sibling localRootTypeInfo |

	self initializeHierarchyForTestingInstanceVariablesTypes.
	localRootTypeInfo := TypeInfoRootTestClass instanceVariablesTypes localTypeInfoOf: 'ivroot'.

	sibling := TypeInfoSibling1TestClass new.

	sibling ivroot: nil.

	self deny: localRootTypeInfo includesNil! !

!InstanceVariableTypeInfoTest methodsFor: 'set up' stamp: 'HAW 27/Nov/2018, 6:04:54 pm (UTC)'!
initializeHierarchyForTestingInstanceVariablesTypes

	TypeInfoRootTestClass withAllSubclassesDo: [ :aClass | aClass initializeInstanceVariablesRawTypes]! !

!MethodVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 3/Apr/2025, 11:36:21 pm (UTC)'!
assertTypeIsRemovedFor: aVariableName

	| classToRemove typeInfo methodUnderTest |

	classToRemove := self createClassNamed: #LiveTypingClassToBeRemoved.
	methodUnderTest := self class >> #methodWithParameterOfClassToRemove:.
	methodUnderTest initializeTypeInformation.
	self methodWithParameterOfClassToRemove: classToRemove new.
	self methodWithParameterOfClassToRemove: classToRemove.

	typeInfo := methodUnderTest typeInfoOfVariableNamed: aVariableName.

	self assert: typeInfo typesSize equals: 2.
	self assert: (typeInfo typesIncludes: classToRemove).
	self assert: (typeInfo typesIncludes: classToRemove class).

	classToRemove removeFromSystem.

	self assert: typeInfo isTypesEmpty ! !

!MethodVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 28/Feb/2019, 9:21:54 pm (UTC)'!
test01RemovingAClassRemovesItFromMethodVariableRawTypesForParameter

	self assertTypeIsRemovedFor: 'p1'! !

!MethodVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 3/Apr/2025, 11:37:45 pm (UTC)'!
test02RemovingAClassRemovesItsClassFromMethodVariableRawTypesForParameter

	| classToRemove typeInfo |

	classToRemove := self createClassNamed: #LiveTypingClassToBeRemoved.
	self methodWithParameterOfClassToRemove: classToRemove.

	typeInfo := (self class compiledMethodAt: #methodWithParameterOfClassToRemove:) typeInfoOfVariableNamed: 'p1'.

	self assert: typeInfo typesSize equals: 1.
	self assert: (typeInfo typesIncludes: classToRemove class).

	classToRemove removeFromSystem.

	self assert: typeInfo isTypesEmpty ! !

!MethodVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 28/Feb/2019, 9:23:53 pm (UTC)'!
test03RemovingAClassRemovesItFromMethodVariablesRawTypes

	self assertTypeIsRemovedFor: 'tempNotInRemoteVector'! !

!MethodVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 28/Feb/2019, 9:24:09 pm (UTC)'!
test04RemovingAClassRemovesItFromMethodVariableRemoteVectorRawTypes

	self assertTypeIsRemovedFor: 'tempInRemoteVector'! !

!MethodVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 10:32:47 pm (UTC)'!
test05LiveTypeOfAVariableOfAMethodIsTheLiveTypeOfItsTypes

	| method |

	method := self class >> #methodStoringItsParameter:.
	method initializeTypeInformation.
	self methodStoringItsParameter: 1.
	self methodStoringItsParameter: 1/2.

	self assert: (method liveTypeOfVariableNamed: 'aParameter') printString equals: '<Number # SmallInteger | Fraction>'! !

!MethodVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 10:34:30 pm (UTC)'!
test06LiveTypeOfAVariableAMethodDoesNotDefineIsTheValueOfTheAbsentBlock

	| method |

	method := self class >> #methodStoringItsParameter:.

	self assert: (method liveTypeOfVariableNamed: 'notDefined' ifAbsent: [ 'absent' ]) equals: 'absent'! !

!MethodVariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 10:35:47 pm (UTC)'!
test07LiveTypeOfAMethodVariableOfAClassAtASelectorIsTheOneOfItsMethod

	| method |

	method := self class >> #methodStoringItsParameter:.
	method initializeTypeInformation.
	self methodStoringItsParameter: 1.

	self
		assert: (self class liveTypeOfMethodVariableNamed: 'aParameter' at: #methodStoringItsParameter:) printString
		equals: '<SmallInteger>'! !

!MethodVariableTypeInfoTest methodsFor: 'test data' stamp: 'HAW 13/Sep/2026, 10:32:47 pm (UTC)'!
methodStoringItsParameter: aParameter

	| storedParameter |

	storedParameter := aParameter.

	^storedParameter! !

!MethodVariableTypeInfoTest methodsFor: 'test data' stamp: 'HAW 28/Feb/2019, 9:23:21 pm (UTC)'!
methodWithParameterOfClassToRemove: p1

	| tempNotInRemoteVector tempInRemoteVector |

	tempNotInRemoteVector := p1.
	[ tempInRemoteVector := p1 ] value.

	^10! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 2:48:50 pm (UTC)'!
test01QuickReturnSelfMethodsReturnSelfTypeAsReturnType

	| method returnTypes |

	method := self class >> #quickReturnSelf.
	returnTypes := method returnTypes.

	self assert: returnTypes size equals: 1.
	self assert: returnTypes anyOne class equals: SelfType
! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 30/Oct/2018, 12:39:17 am (UTC)'!
test02QuickReturnTrueMethodsReturnTrueReturnType

	self assertReturnTypeOf: #quickReturnTrue is: true class.
	! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 30/Oct/2018, 12:40:42 am (UTC)'!
test03QuickReturnFalseMethodsReturnFalseAsReturnType

	self assertReturnTypeOf: #quickReturnFalse is: false class.
	! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 30/Oct/2018, 12:42:36 am (UTC)'!
test04QuickReturnNilMethodsReturnUndefinedObjectAsReturnType

	self assertReturnTypeOf: #quickReturnNil is: nil class.
	! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 30/Oct/2018, 12:44:02 am (UTC)'!
test05QuickReturnMinusOneMethodsReturnSmallIntegerAsReturnType

	self assertReturnTypeOf: #quickReturnMinusOne is: -1 class.
	! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 30/Oct/2018, 12:45:51 am (UTC)'!
test06QuickReturnZeroMethodsReturnSmallIntegerAsReturnType

	self assertReturnTypeOf: #quickReturnZero is: 0 class.
	! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 30/Oct/2018, 12:45:38 am (UTC)'!
test07QuickReturnOneMethodsReturnSmallIntegerAsReturnType

	self assertReturnTypeOf: #quickReturnOne is: 1 class.
	! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 30/Oct/2018, 12:51:55 am (UTC)'!
test08QuickReturnTwoMethodsReturnSmallIntegerAsReturnType

	self assertReturnTypeOf: #quickReturnTwo is: 2 class.
	! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 30/Oct/2018, 1:00:09 am (UTC)'!
test09QuickReturnOfFirstInstanceVariableMethodsReturnInstanceVariableTypesAsReturnType

	self class initializeInstanceVariablesRawTypes.
	iv1 := 'hello'.
	iv1 := 1.

	self assertReturnTypeOf: #quickReturnFirstInstanceVariable are: (Array with: 'hello' class with: 1 class)! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 30/Oct/2018, 1:13:24 am (UTC)'!
test10QuickReturnOfSecondInstanceVariableMethodsReturnInstanceVariableTypesAsReturnType

	self class initializeInstanceVariablesRawTypes.
	iv2 := 1.0.
	iv2 := 1.

	self assertReturnTypeOf: #quickReturnSecondInstanceVariable are: (Array with: 1.0 class with: 1 class)! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 18/Jan/2019, 1:10:49 pm (UTC)'!
test11classMethodReturnsClassTypeAsReturnType

	| method returnTypes |

	method := Object >> #class.
	returnTypes := method returnTypes.

	self assert: returnTypes size equals: 1.
	self assert: returnTypes anyOne class equals: ClassType
! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 18/Jan/2019, 1:12:19 pm (UTC)'!
test12newMethodReturnsInstanceTypeAsReturnType

	| method returnTypes |

	method := Behavior >> #new.
	returnTypes := method returnTypes.

	self assert: returnTypes size equals: 1.
	self assert: returnTypes anyOne class equals: InstanceType ! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 18/Jan/2019, 1:10:32 pm (UTC)'!
test13yourselfMethodReturnsSelfTypeAsReturnType

	| method returnTypes |

	method := Object >> #yourself.
	returnTypes := method returnTypes.

	self assert: returnTypes size equals: 1.
	self assert: returnTypes anyOne class equals: SelfType ! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 3/Apr/2025, 11:37:09 pm (UTC)'!
test14RemovingAClassRemovesItAndItsClassFromMethodReturnType

	| classToRemove typeInfo methodUnderTest |

	classToRemove := self createClassNamed: #LiveTypingClassToBeRemoved.
	methodUnderTest := self class compiledMethodAt: #methodReturningInstanceOfClassToRemove:.
	methodUnderTest initializeTypeInformation.

	self methodReturningInstanceOfClassToRemove: classToRemove new.
	self methodReturningInstanceOfClassToRemove: classToRemove.

	typeInfo := methodUnderTest returnTypeInfo.

	self assert: typeInfo typesSize equals: 2.
	self assert: (typeInfo typesIncludes: classToRemove).
	self assert: (typeInfo typesIncludes: classToRemove class).

	classToRemove removeFromSystem.

	self assert: typeInfo isTypesEmpty ! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 10/Aug/2019, 3:45:14 pm (UTC)'!
test15ReturnTypesOfAbstractMethodsIncludesSubclassesImplementationsTypes

	| returnTypes |

	TypeInfoRootTestClass allSubclassesDo: [ :aSubclass | aSubclass new implementedOnAll: 1 ].

	returnTypes := TypeInfoRootTestClass returnTypesAt: #implementedOnAll:.

	self assert: 2 equals: returnTypes size.
	TypeInfoRootTestClass allSubclassesDo: [ :aSubclass |
		self assert: (returnTypes includesAllOf: (aSubclass returnTypesAt: #implementedOnAll:)) ].! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 10/Aug/2019, 3:50:08 pm (UTC)'!
test16ReturnTypesOfAbstractMethodWorksWhenNotImplementedInAllSubclasses

	| returnTypes |

	returnTypes := TypeInfoRootTestClass returnTypesAt: #implementedOnSibling1Only.

	self assert: 1 equals: returnTypes size.
	self assert: (returnTypes includesAllOf: (TypeInfoSibling1TestClass returnTypesAt: #implementedOnSibling1Only)) ! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 10:27:27 pm (UTC)'!
test17ReturnLiveTypeOfAMethodIsTheLiveTypeOfItsReturnTypes

	self assert: (self class >> #quickReturnTrue) returnLiveType printString equals: '<True>'! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 10:28:14 pm (UTC)'!
test18ReturnLiveTypeAtASelectorIsTheReturnLiveTypeOfTheMethodOfTheClass

	self assert: (self class returnLiveTypeAt: #quickReturnTrue) printString equals: '<True>'! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 18/Dec/2026, 7:23:09 pm (UTC)'!
test19ReturnLiveTypeOfAMethodReturningSelfPrintsAsSelf

	self assert: (self class >> #quickReturnSelf) returnLiveType printString equals: '<self>'! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 18/Dec/2026, 7:23:09 pm (UTC)'!
test20ReturnLiveTypeAtASelectorOfAMethodReturningSelfPrintsAsSelf

	self assert: (self class returnLiveTypeAt: #quickReturnSelf) printString equals: '<self>'! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 10:21:49 pm (UTC)'!
test21ReturnLiveTypeOfAMethodReturningTheClassOfItsReceiverPrintsAsClass

	self assert: (Object >> #class) returnLiveType printString equals: '<class>'! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 10:22:21 pm (UTC)'!
test22ReturnLiveTypeOfAMethodReturningAnInstanceOfItsReceiverPrintsAsInstance

	self assert: (Behavior >> #new) returnLiveType printString equals: '<instance>'! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 18/Dec/2026, 8:15:22 pm (UTC)'!
test23ReturnTypesOfAbstractMethodHaveTheSubclassThatReturnsSelfInsteadOfSelf

	self
		assert: (TypeInfoRootTestClass returnTypesAt: #implementedOnSibling1ReturningSelf)
		equals: {TypeInfoSibling1TestClass}! !

!ReturnTypeInfoTest methodsFor: 'tests' stamp: 'HAW 18/Dec/2026, 8:43:09 pm (UTC)'!
test24ReturnTypesOfAbstractMethodHaveTheSubclassesThatInheritAnImplementationReturningSelf

	| subclassInheritingTheImplementation |

	subclassInheritingTheImplementation := self
		createClassNamed: #LiveTypingClassInheritingAnImplementation
		subclassOf: TypeInfoSibling1TestClass.

	self
		assert: (TypeInfoRootTestClass returnTypesAt: #implementedOnSibling1ReturningSelf) asSet
		equals: (Set with: TypeInfoSibling1TestClass with: subclassInheritingTheImplementation)! !

!ReturnTypeInfoTest methodsFor: 'assertions' stamp: 'HAW 17/Jan/2019, 2:46:48 pm (UTC)'!
assertReturnTypeOf: aSelector are: types

	| method methodReturnTypeInfo |

	method := self class >> aSelector.
	methodReturnTypeInfo := method returnTypeInfo.

	self assert: types size equals: methodReturnTypeInfo typesSize.
	self assert: (methodReturnTypeInfo typesIncludesAllOf: types)! !

!ReturnTypeInfoTest methodsFor: 'assertions' stamp: 'HAW 30/Oct/2018, 12:58:16 am (UTC)'!
assertReturnTypeOf: aSelector is: aType

	self assertReturnTypeOf: aSelector are: (Array with: aType)! !

!ReturnTypeInfoTest methodsFor: 'test data' stamp: 'HAW 23/Feb/2019, 12:57:58 am (UTC)'!
methodReturningInstanceOfClassToRemove: aClassToRemoveInstance

	^aClassToRemoveInstance! !

!ReturnTypeInfoTest methodsFor: 'test data' stamp: 'HAW 30/Oct/2018, 12:40:21 am (UTC)'!
quickReturnFalse

	^false! !

!ReturnTypeInfoTest methodsFor: 'test data' stamp: 'HAW 30/Oct/2018, 12:51:45 am (UTC)'!
quickReturnFirstInstanceVariable

	^iv1! !

!ReturnTypeInfoTest methodsFor: 'test data' stamp: 'HAW 30/Oct/2018, 12:43:30 am (UTC)'!
quickReturnMinusOne

	^-1! !

!ReturnTypeInfoTest methodsFor: 'test data' stamp: 'HAW 30/Oct/2018, 12:42:16 am (UTC)'!
quickReturnNil

	^nil! !

!ReturnTypeInfoTest methodsFor: 'test data' stamp: 'HAW 30/Oct/2018, 12:44:40 am (UTC)'!
quickReturnOne

	^1! !

!ReturnTypeInfoTest methodsFor: 'test data' stamp: 'HAW 30/Oct/2018, 1:12:20 am (UTC)'!
quickReturnSecondInstanceVariable

	^iv2! !

!ReturnTypeInfoTest methodsFor: 'test data' stamp: 'HAW 30/Oct/2018, 12:24:29 am (UTC)'!
quickReturnSelf

	^self! !

!ReturnTypeInfoTest methodsFor: 'test data' stamp: 'HAW 30/Oct/2018, 12:36:02 am (UTC)'!
quickReturnTrue

	^true! !

!ReturnTypeInfoTest methodsFor: 'test data' stamp: 'HAW 30/Oct/2018, 12:50:11 am (UTC)'!
quickReturnTwo

	^2! !

!ReturnTypeInfoTest methodsFor: 'test data' stamp: 'HAW 30/Oct/2018, 12:49:22 am (UTC)'!
quickReturnZero

	^0! !

!AddParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 17/Aug/2019, 6:45:17 pm (UTC)'!
test01_01_DoesNotChangePossibleMessageSendWhenInstructedToDoSoWithKeywordMessages

	| classToRefactor oldSelector senderToChange refactor |

	oldSelector := #m1:m3:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classToRefactor compile: 'm1: p1 m3: p3'.
	classToRefactor compile: senderToChange, ' | x | self m1: 1 m3: 3. false ifTrue: [ x m1: 1 m3: 3 ]'.
	classToRefactor new perform: senderToChange.

	refactor := AddParameterWithActualScope
		named: 'p2'
		at: 2
		initializedWith: '2'
		using: #m2:
		toKeywordSelector: oldSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	refactor apply.

	self assert: (classToRefactor>>senderToChange) sourceCode equals: senderToChange, ' | x | self m1: 1 m2: 2 m3: 3. false ifTrue: [ x m1: 1 m3: 3 ]'.
	! !

!AddParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 17/Aug/2019, 6:28:35 pm (UTC)'!
test01DoesNotChangePossibleMessageSendWhenInstructedToDoSo

	| classToRefactor oldSelector senderToChange refactor |

	oldSelector := #m1.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classToRefactor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x | self ', oldSelector, '. false ifTrue: [ x ', oldSelector, ' ]'.
	classToRefactor new perform: senderToChange.

	refactor := AddParameterWithActualScope
		named: 'p1'
		initializedWith: '1'
		toUnarySelector: oldSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	refactor apply.

	self assert: (classToRefactor>>senderToChange) sourceCode equals: senderToChange, ' | x | self m1: 1. false ifTrue: [ x ', oldSelector, ' ]'.
	! !

!AddParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 17/Aug/2019, 7:26:59 pm (UTC)'!
test02_01_CanNotAddParameterWithReceiverTypeOfMessageSendNotIncludedInImplementorsForKeywordMessage

	| classToRefactor oldSelector senderToChange classOfOtherImplementor messageSendWithInvalidReceiverTypes |

	oldSelector := #m1:m3:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: 'm1: p1 m3: p3'.
	classOfOtherImplementor compile: 'm1: p1 m3: p3'.
	classToRefactor compile: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x m1: 1 m3: 3'.
	classToRefactor new perform: senderToChange.

	self
		should: [
			AddParameterWithActualScope
				named: 'p2'
				at: 2
				initializedWith: '2'
				using: #m2:
				toKeywordSelector: oldSelector
				implementors: { classToRefactor>>oldSelector }
				senders: { classToRefactor>>senderToChange }
				withPossibleMessageSends: false ]
		raise: CanNotChangeSelectorWithNotIncludedTypes
		withExceptionDo: [ :anError |
			self assert: 1 equals: anError messageSendsWithInvalidReceiverTypes size.
			messageSendWithInvalidReceiverTypes := anError messageSendsWithInvalidReceiverTypes anyOne.
			self assert: classToRefactor>>senderToChange equals: messageSendWithInvalidReceiverTypes first.
			self assert: 'x' equals: messageSendWithInvalidReceiverTypes second receiver name.
			self assert: (messageSendWithInvalidReceiverTypes second selector isNamed: oldSelector).
			self assert: 1 equals: messageSendWithInvalidReceiverTypes third size.
			self assert: (messageSendWithInvalidReceiverTypes third includes: classOfOtherImplementor) ]
	! !

!AddParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 17/Aug/2019, 7:24:04 pm (UTC)'!
test02CanNotAddParameterWithReceiverTypeOfMessageSendNotIncludedInImplementors

	| classToRefactor oldSelector senderToChange classOfOtherImplementor messageSendWithInvalidReceiverTypes |

	oldSelector := #m1.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: oldSelector asString.
	classOfOtherImplementor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x ', oldSelector.
	classToRefactor new perform: senderToChange.

	self
		should: [
		 	AddParameterWithActualScope
				named: 'p1'
				initializedWith: '1'
				toUnarySelector: oldSelector
				implementors: { classToRefactor>>oldSelector }
				senders: { classToRefactor>>senderToChange }
				withPossibleMessageSends: false. ]
		raise: CanNotChangeSelectorWithNotIncludedTypes
		withExceptionDo: [ :anError |
			self assert: 1 equals: anError messageSendsWithInvalidReceiverTypes size.
			messageSendWithInvalidReceiverTypes := anError messageSendsWithInvalidReceiverTypes anyOne.
			self assert: classToRefactor>>senderToChange equals: messageSendWithInvalidReceiverTypes first.
			self assert: 'x' equals: messageSendWithInvalidReceiverTypes second receiver name.
			self assert: (messageSendWithInvalidReceiverTypes second selector isNamed: oldSelector).
			self assert: 1 equals: messageSendWithInvalidReceiverTypes third size.
			self assert: (messageSendWithInvalidReceiverTypes third includes: classOfOtherImplementor) ]
	! !

!AddParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 17/Aug/2019, 7:44:50 pm (UTC)'!
test03AddParameterWhenReceiverTypeOfMessageSendIsSubtypeOfImplementorsType

	| classToRefactor oldSelector senderToChange refactor |

	oldSelector := #m1.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	self createClassNamed: self classOfOtherImplementorName subclassOf: classToRefactor.
	classToRefactor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x | x := ', self classOfOtherImplementorName, ' new. x ', oldSelector.
	classToRefactor new perform: senderToChange.

	refactor := AddParameterWithActualScope
		named: 'p1'
		initializedWith: '1'
		toUnarySelector: oldSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.
	refactor apply.

	self assert: (classToRefactor>>senderToChange) sourceCode equals: senderToChange, ' | x | x := ', self classOfOtherImplementorName, ' new. x m1: 1'.! !

!AddParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 17/Aug/2019, 7:46:11 pm (UTC)'!
test04AddParameterWhenReceiverTypeOfMessageSendIsEqualToImplementorsTypes

	| classToRefactor oldSelector senderToChange refactor classOfOtherImplementor |

	oldSelector := #m1.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: oldSelector asString.
	classOfOtherImplementor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x ', oldSelector.
	classToRefactor new perform: senderToChange.

	refactor := AddParameterWithActualScope
		named: 'p1'
		initializedWith: '1'
		toUnarySelector: oldSelector
		implementors: { classToRefactor>>oldSelector.   classOfOtherImplementor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	refactor apply.

	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x m1: 1'.! !

!AddParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 17/Aug/2019, 7:47:31 pm (UTC)'!
test05AddParameterInDifferentMessageSendsWithReceiverTypeIsIncludedInImplementorsType

	| classToRefactor oldSelector senderToChange refactor classOfOtherImplementor |

	oldSelector := #m1.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: oldSelector asString.
	classOfOtherImplementor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x y | x := self. y := ', self classOfOtherImplementorName, ' new. x ', oldSelector, '. y ', oldSelector.
	classToRefactor new perform: senderToChange.

	refactor := AddParameterWithActualScope
		named: 'p1'
		initializedWith: '1'
		toUnarySelector: oldSelector
		implementors: { classToRefactor>>oldSelector.   classOfOtherImplementor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	refactor apply.

	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' | x y | x := self. y := ', self classOfOtherImplementorName, ' new. x m1: 1. y m1: 1'! !

!AddParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 17/Aug/2019, 7:48:39 pm (UTC)'!
test06AddParameterInDifferentMessageSendsWithReceiverTypeEqualToImplementorsType

	| classToRefactor oldSelector senderToChange refactor classOfOtherImplementor |

	oldSelector := #m1.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: oldSelector asString.
	classOfOtherImplementor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x y | x := y:= self. x := y := ', self classOfOtherImplementorName, ' new. x ', oldSelector, '. y ', oldSelector.
	classToRefactor new perform: senderToChange.

	refactor := AddParameterWithActualScope
		named: 'p1'
		initializedWith: '1'
		toUnarySelector: oldSelector
		implementors: { classToRefactor>>oldSelector.   classOfOtherImplementor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	refactor apply.

	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' | x y | x := y:= self. x := y := ', self classOfOtherImplementorName, ' new. x m1: 1. y m1: 1'.! !

!AddParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 17/Aug/2019, 7:49:48 pm (UTC)'!
test07AddParameterToPossibleMessageSendIfInstructedToDoSo

	| classToRefactor oldSelector senderToChange refactor |

	oldSelector := #m1.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classToRefactor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x | self ', oldSelector, '. false ifTrue: [ x ', oldSelector, ' ]'.
	classToRefactor new perform: senderToChange.

	refactor := AddParameterWithActualScope
		named: 'p1'
		initializedWith: '1'
		toUnarySelector: oldSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: true.

	refactor apply.

	self assert: (classToRefactor>>senderToChange) sourceCode equals: senderToChange, ' | x | self m1: 1. false ifTrue: [ x m1: 1 ]'.
	! !

!AddParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 17/Aug/2019, 7:50:59 pm (UTC)'!
test08AddParameterWithReceiverTypeOfMessageSendNotIncludedInImplementorsButSelectorNotImplementedInTypeHierarchy

	| classToRefactor oldSelector senderToChange newSelector classOfOtherImplementor rename |

	oldSelector := #m1.
	newSelector := #m1:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classOfOtherImplementor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x ', oldSelector.
	classToRefactor new perform: senderToChange.

	rename := AddParameterWithActualScope
		named: 'p1'
		initializedWith: '1'
		toUnarySelector: oldSelector
		implementors: { classOfOtherImplementor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	rename apply.

	self deny: (classToRefactor canUnderstand: newSelector).
	self assert: (classOfOtherImplementor canUnderstand: newSelector).
	self deny: (classOfOtherImplementor canUnderstand: oldSelector).
	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x m1: 1'.! !

!AddParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 18/Aug/2019, 10:30:39 pm (UTC)'!
test09AddParameterOnlyToValidMessageSendWhenMoreSendsInSameMethod

	| classToRefactor oldSelector senderToChange newSelector classOfOtherImplementor rename |

	oldSelector := #m1.
	newSelector := #m1:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: oldSelector asString.
	classOfOtherImplementor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' self ', oldSelector, '. ', self classOfOtherImplementorName, ' new ', oldSelector.
	classToRefactor new perform: senderToChange.

	rename := AddParameterWithActualScope
		named: 'p1'
		initializedWith: '1'
		toUnarySelector: oldSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	rename apply.

	self assert: (classToRefactor canUnderstand: newSelector).
	self deny: (classToRefactor canUnderstand: oldSelector).
	self assert: (classOfOtherImplementor canUnderstand: oldSelector).
	self deny: (classOfOtherImplementor canUnderstand: newSelector).
	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' self m1: 1. ', self classOfOtherImplementorName, ' new ', oldSelector .! !

!AddParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 18/Aug/2019, 2:53:08 pm (UTC)'!
test10UsesTheModifiedSourceCodeWhenAddingParameterToMethodWithSureAndPossibleSenders

	| classToRefactor oldSelector senderToChange rename |

	oldSelector := #m1.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classToRefactor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' |x| self ', oldSelector, '. x ', oldSelector.

	rename :=AddParameterWithActualScope
		named: 'p1'
		initializedWith: '1'
		toUnarySelector: oldSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange. }
		withPossibleMessageSends: false.

	rename apply.

	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' |x| self m1: 1. x ', oldSelector.! !

!AddParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 17/Aug/2019, 11:18:58 pm (UTC)'!
test11CanNotAddParameterWithReceiverTypeOfCascadeMessageSendNotIncludedInImplementors

	| classToRefactor oldSelector senderToChange classOfOtherImplementor messageSendWithInvalidReceiverTypes |

	oldSelector := #m1.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: oldSelector asString.
	classOfOtherImplementor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x ', oldSelector, '; printString'.
	classToRefactor new perform: senderToChange.

	self
		should: [
		 	AddParameterWithActualScope
				named: 'p1'
				initializedWith: '1'
				toUnarySelector: oldSelector
				implementors: { classToRefactor>>oldSelector }
				senders: { classToRefactor>>senderToChange }
				withPossibleMessageSends: false. ]
		raise: CanNotChangeSelectorWithNotIncludedTypes
		withExceptionDo: [ :anError |
			self assert: 1 equals: anError messageSendsWithInvalidReceiverTypes size.
			messageSendWithInvalidReceiverTypes := anError messageSendsWithInvalidReceiverTypes anyOne.
			self assert: classToRefactor>>senderToChange equals: messageSendWithInvalidReceiverTypes first.
			self assert: 'x' equals: messageSendWithInvalidReceiverTypes second receiverOrCascadeReceiver name.
			self assert: (messageSendWithInvalidReceiverTypes second selector isNamed: oldSelector).
			self assert: 1 equals: messageSendWithInvalidReceiverTypes third size.
			self assert: (messageSendWithInvalidReceiverTypes third includes: classOfOtherImplementor) ]
	! !

!AddParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 28/Oct/2019, 4:06:06 am (UTC)'!
test12SuperclassInstanceCreationMessagesShouldNotBeUsed

	| instanceCreationMethod |

	(AddParameter class organization listAtCategoryNamed: Categorizer instanceCreation) do: [ :anInstanceCreationSelector |
		instanceCreationMethod := AddParameterWithActualScope class compiledMethodAt: anInstanceCreationSelector ifAbsent: [ self fail ].
		self assert: (instanceCreationMethod sendsSelector: #shouldNotImplement) ]! !

!AddParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 18/Aug/2019, 10:37:41 pm (UTC)'!
test13AddLastParameterCorrectly

	| classToRefactor oldSelector senderToChange refactor |

	oldSelector := #m1:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	self createClassNamed: self classOfOtherImplementorName subclassOf: classToRefactor.
	classToRefactor compile: 'm1: p1'.
	classToRefactor compile: senderToChange, ' self m1: 1'.
	classToRefactor new perform: senderToChange.

	refactor := AddParameterWithActualScope
		named: 'p2'
		initializedWith: '2'
		using: #m2:
		toKeywordSelector: oldSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.
	refactor apply.

	self assert: (classToRefactor>>senderToChange) sourceCode equals: senderToChange, ' self m1: 1 m2: 2'.! !

!AddParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 14/Sep/2026, 9:06:01 pm (UTC)'!
test14TheParenthesesOfASendOutsideTheScopeAreLeftAsTheyAre

	| classToRefactor oldSelector senderToChange classOfOtherImplementor refactoring |

	oldSelector := #m1.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: oldSelector asString.
	classOfOtherImplementor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' self m1 yourself. ', self classOfOtherImplementorName, ' new m1 yourself'.
	classToRefactor new perform: senderToChange.

	refactoring := AddParameterWithActualScope
		named: 'p1'
		initializedWith: '1'
		toUnarySelector: oldSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.
	refactoring apply.

	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' (self m1: 1) yourself. ', self classOfOtherImplementorName, ' new m1 yourself'! !

!AddParameterWithActualScopeTest methodsFor: 'class factory' stamp: 'HAW 17/Aug/2019, 2:40:33 pm (UTC)'!
classOfOtherImplementorName

	^#ClassOfSender! !

!AddParameterWithActualScopeTest methodsFor: 'class factory' stamp: 'HAW 17/Aug/2019, 2:40:51 pm (UTC)'!
classToRefactorName

	^#ClassToAddParameter! !

!ExtractAsParameterWithActualScopeTest methodsFor: 'class factory' stamp: 'HAW 15/Sep/2026, 12:13:35 am (UTC)'!
classOfOtherImplementorName

	^#ClassOfSender! !

!ExtractAsParameterWithActualScopeTest methodsFor: 'class factory' stamp: 'HAW 15/Sep/2026, 12:13:35 am (UTC)'!
classToRefactorName

	^#ClassToExtractFrom! !

!ExtractAsParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 15/Sep/2026, 12:18:17 am (UTC)'!
test01ExtractingAsAParameterInTheActualScopeAddsTheParenthesesTheSendNeedsAndLeavesTheOthers

	| classToRefactor classOfOtherImplementor refactoring |

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self
		createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: 'm1 ^42'.
	classOfOtherImplementor compile: 'm1 ^42'.
	classToRefactor compile: 'm3 ^{ self m1 yourself. ', self classOfOtherImplementorName, ' new m1 yourself }'.
	classToRefactor new m3.

	refactoring := ExtractAsParameterWithActualScope
		named: 'aNumber'
		extractedFromAll: { 5 to: 6 }
		at: classToRefactor >> #m1
		implementors: { classToRefactor >> #m1 }
		senders: { classToRefactor >> #m3 }
		withPossibleMessageSends: false.
	refactoring apply.

	self
		assert: (classToRefactor sourceCodeAt: #m3)
		equals: 'm3 ^{ (self m1: 42) yourself. ', self classOfOtherImplementorName, ' new m1 yourself }'! !

!InlineMethodWithActualScopeApplierTest methodsFor: 'test support' stamp: 'HAW 25/Sep/2026, 7:42:48 pm (UTC)'!
applierInActualScopeInlining: aSelector of: aClass

	| applier |

	applier := InlineMethodWithActualScopeApplier on: nil forMethod: (aClass >> aSelector) asMethodReference.
	applier instVarNamed: 'scopeChoice' put: (applier scopeOptionLabels indexOf: 'Actual Scope').
	applier
		initializeImplementorsAndMessageSends;
		calculateImplementorsAndSenders.

	^applier! !

!InlineMethodWithActualScopeApplierTest methodsFor: 'test support' stamp: 'HAW 22/Dec/2026, 3:41:35 pm (UTC)'!
applierInActualScopeInliningTheSend: aSendReference

	| applier |

	applier := InlineMethodWithActualScopeApplier on: nil forMessageSend: aSendReference.
	applier instVarNamed: 'scopeChoice' put: (applier scopeOptionLabels indexOf: 'Actual Scope').
	applier instVarNamed: 'shouldInlineTriggeringMessageSendOnly' put: false.
	applier
		initializeImplementorsAndMessageSends;
		calculateImplementorsAndSenders.

	^applier! !

!InlineMethodWithActualScopeApplierTest methodsFor: 'test support' stamp: 'HAW 25/Sep/2026, 7:42:48 pm (UTC)'!
classOfOtherImplementorName

	^#ClassOfOtherImplementor! !

!InlineMethodWithActualScopeApplierTest methodsFor: 'test support' stamp: 'HAW 25/Sep/2026, 7:42:48 pm (UTC)'!
classToRefactorName

	^#ClassToInline! !

!InlineMethodWithActualScopeApplierTest methodsFor: 'test support' stamp: 'HAW 25/Sep/2026, 7:42:48 pm (UTC)'!
compileClassesSendingTheSelectorToInline

	| classToRefactor classOfOtherImplementor |

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: 'm1 ^3 factorial'.
	classOfOtherImplementor compile: 'm1 ^3 factorial'.
	classToRefactor compile: 'm2 ^{ self m1. ' , self classOfOtherImplementorName , ' new m1 }'.
	classToRefactor new m2.

	^classToRefactor! !

!InlineMethodWithActualScopeApplierTest methodsFor: 'test support' stamp: 'HAW 22/Dec/2026, 3:41:35 pm (UTC)'!
sendsOf: aSelector in: aSendingSelector of: aClass

	^InlineMethod findReferencesToSelector: aSelector in: (MethodReference class: aClass selector: aSendingSelector)! !

!InlineMethodWithActualScopeApplierTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 3:41:35 pm (UTC)'!
test01TheImplementorsInTheActualScopeAreTheOnesTheSendsReallyReached

	| classToRefactor sendToSelf applier |

	classToRefactor := self compileClassesSendingTheSelectorToInline.
	sendToSelf := (self sendsOf: #m1 in: #m2 of: classToRefactor) detect: [ :aSend | aSend messageNode receiver referencesSelf ].

	applier := self applierInActualScopeInliningTheSend: sendToSelf.

	self assert: (applier implementors collect: [ :anImplementor | anImplementor methodClass ]) asArray equals: { classToRefactor }! !

!InlineMethodWithActualScopeApplierTest methodsFor: 'tests' stamp: 'HAW 25/Sep/2026, 7:44:03 pm (UTC)'!
test02TheSendsInTheActualScopeAreTheOnesThatReallyReachedTheClass

	| classToRefactor applier |

	classToRefactor := self compileClassesSendingTheSelectorToInline.

	applier := self applierInActualScopeInlining: #m1 of: classToRefactor.

	self assert: applier messageSendsToInline size equals: 1.
	self assert: applier messageSendsToInline anyOne messageNode receiver referencesSelf! !

!InlineMethodWithActualScopeApplierTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 3:41:35 pm (UTC)'!
test03TheImplementorsWhenInliningASendAreTheOnesOfTheLiveTypeOfItsReceiver

	| classToRefactor applier |

	classToRefactor := self compileClassesSendingTheSelectorToInline.
	classToRefactor compile: 'm3 ^', self classOfOtherImplementorName, ' new m1'.

	applier := self applierInActualScopeInliningTheSend: (self sendsOf: #m1 in: #m3 of: classToRefactor) anyOne.

	self
		assert: (applier implementors collect: [ :anImplementor | anImplementor methodClass name ]) asArray
		equals: { self classOfOtherImplementorName }! !

!InlineMethodWithActualScopeTest methodsFor: 'class factory' stamp: 'HAW 15/Sep/2026, 12:13:35 am (UTC)'!
classOfOtherImplementorName

	^#ClassOfSender! !

!InlineMethodWithActualScopeTest methodsFor: 'class factory' stamp: 'HAW 15/Sep/2026, 12:13:35 am (UTC)'!
classToRefactorName

	^#ClassToInline! !

!InlineMethodWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 15/Sep/2026, 12:18:17 am (UTC)'!
test01InliningInTheActualScopeDropsTheParenthesesTheInlinedExpressionDoesNotNeedAndKeepsTheOthers

	| classToRefactor classOfOtherImplementor implementors messageSends sureMessageSends refactoring |

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self
		createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: 'm1 ^3 factorial'.
	classOfOtherImplementor compile: 'm1 ^3 factorial'.
	classToRefactor compile: 'm2 ^{ (self m1) printString. (', self classOfOtherImplementorName, ' new m1) printString }'.
	classToRefactor new m2.

	implementors := OrderedCollection new.
	messageSends := OrderedCollection new.
	InlineMethodWithActualScope
		addActualImplementorsOf: #m1
		in: classToRefactor
		to: implementors
		andActualMessageSendsTo: messageSends
		inSystem: Smalltalk.
	sureMessageSends := messageSends select: [ :each |
		each methodReference isValid and: [ each isPossibleMessageSend not ] ].
	refactoring := InlineMethodWithActualScope
		from: classToRefactor >> #m1
		intoSendersAndUsages: sureMessageSends
		removeMethod: true.
	refactoring apply.

	self
		assert: (classToRefactor sourceCodeAt: #m2)
		equals: 'm2 ^{ 3 factorial printString. (', self classOfOtherImplementorName, ' new m1) printString }'! !

!MoveToInstanceOrClassMethodInActualScopeTest methodsFor: 'class factory' stamp: 'HAW 16/Sep/2026, 12:02:51 am (UTC)'!
classOfOtherImplementorName

	^#ClassOfOtherImplementor! !

!MoveToInstanceOrClassMethodInActualScopeTest methodsFor: 'class factory' stamp: 'HAW 16/Sep/2026, 12:02:51 am (UTC)'!
classToRefactorName

	^#ClassToMoveMethod! !

!MoveToInstanceOrClassMethodInActualScopeTest methodsFor: 'test support' stamp: 'HAW 16/Sep/2026, 12:16:13 am (UTC)'!
actualSendersOf: aSelector in: aClass

	| implementors senders |

	implementors := OrderedCollection new.
	senders := OrderedCollection new.
	MoveToInstanceOrClassMethod
		addActualImplementorsOf: aSelector
		in: aClass
		to: implementors
		andActualSendersTo: senders
		inSystem: Smalltalk.

	^(senders
		select: [ :aSender | aSender isValid and: [ aSender isPossibleSender not ] ]
		thenCollect: [ :aSender | aSender compiledMethod ]) asArray! !

!MoveToInstanceOrClassMethodInActualScopeTest methodsFor: 'test support' stamp: 'HAW 16/Sep/2026, 11:23:54 am (UTC)'!
createClassImplementingClassMethodSending: aSenderSource

	| createdClass |

	createdClass := self createClassNamed: self classToRefactorName.
	createdClass class compile: 'm1 ^42'.
	createdClass compile: aSenderSource.
	createdClass new m3.

	^createdClass! !

!MoveToInstanceOrClassMethodInActualScopeTest methodsFor: 'test support' stamp: 'HAW 16/Sep/2026, 11:23:54 am (UTC)'!
createClassNamed: aName implementing: aMethodSource sending: aSenderSource

	| createdClass |

	createdClass := self createClassNamed: aName.
	createdClass compile: aMethodSource.
	createdClass compile: aSenderSource.
	createdClass new m3.

	^createdClass! !

!MoveToInstanceOrClassMethodInActualScopeTest methodsFor: 'test support' stamp: 'HAW 16/Sep/2026, 12:22:29 am (UTC)'!
createClassWithMethodAndSenderRunNamed: aName

	| createdClass |

	createdClass := self createClassNamed: aName.
	createdClass compile: 'm1 ^42'.
	createdClass compile: 'm3 ^self m1'.
	createdClass new m3.

	^createdClass! !

!MoveToInstanceOrClassMethodInActualScopeTest methodsFor: 'test support' stamp: 'HAW 16/Sep/2026, 11:23:54 am (UTC)'!
move: aMethod redirecting: someSenders

	^(MoveToInstanceOrClassMethod
		for: aMethod
		implementors: { aMethod }
		senders: someSenders
		withPossibleMessageSends: false) apply! !

!MoveToInstanceOrClassMethodInActualScopeTest methodsFor: 'test support' stamp: 'HAW 16/Sep/2026, 11:28:38 am (UTC)'!
moveInActualScope: aMethod

	| senders |

	senders := self actualSendersOf: aMethod selector in: aMethod methodClass.

	^self move: aMethod redirecting: senders! !

!MoveToInstanceOrClassMethodInActualScopeTest methodsFor: 'tests' stamp: 'HAW 16/Sep/2026, 11:23:54 am (UTC)'!
test01ActualSendersAreRedirectedAndOthersLeftAlone

	| classToRefactor classOfOtherImplementor senders |

	classToRefactor := self createClassWithMethodAndSenderRunNamed: self classToRefactorName.
	classOfOtherImplementor := self
		createClassWithMethodAndSenderRunNamed: self classOfOtherImplementorName.

	senders := self actualSendersOf: #m1 in: classToRefactor.
	self assert: senders equals: { classToRefactor >> #m3 }.

	self move: classToRefactor >> #m1 redirecting: senders.

	self assert: (classToRefactor sourceCodeAt: #m3) equals: 'm3 ^self class m1'.
	self assert: (classOfOtherImplementor sourceCodeAt: #m3) equals: 'm3 ^self m1'! !

!MoveToInstanceOrClassMethodInActualScopeTest methodsFor: 'tests' stamp: 'HAW 16/Sep/2026, 11:23:54 am (UTC)'!
test02VariableOfImplementorTypeSendsToItsClass

	| classToRefactor |

	classToRefactor := self
		createClassNamed: self classToRefactorName
		implementing: 'm1 ^42'
		sending: 'm3 | x | x := self. ^x m1'.

	self moveInActualScope: classToRefactor >> #m1.

	self assert: (classToRefactor sourceCodeAt: #m3) equals: 'm3 | x | x := self. ^x class m1'.
	self assert: classToRefactor new m3 equals: 42! !

!MoveToInstanceOrClassMethodInActualScopeTest methodsFor: 'tests' stamp: 'HAW 16/Sep/2026, 11:23:54 am (UTC)'!
test03UnaryReceiverOfImplementorTypeSendsToItsClass

	| classToRefactor |

	classToRefactor := self
		createClassNamed: self classToRefactorName
		implementing: 'm1 ^42'
		sending: 'm3 ^self yourself m1'.

	self moveInActualScope: classToRefactor >> #m1.

	self assert: (classToRefactor sourceCodeAt: #m3) equals: 'm3 ^self yourself class m1'! !

!MoveToInstanceOrClassMethodInActualScopeTest methodsFor: 'tests' stamp: 'HAW 16/Sep/2026, 11:26:56 am (UTC)'!
test04KeywordReceiverOfImplementorTypeIsParenthesized

	| classToRefactor |

	classToRefactor := self createClassNamed: self classToRefactorName.
	classToRefactor compile: 'm1 ^42'.
	classToRefactor compile: 'm4: anObject ^self'.
	classToRefactor compile: 'm3 ^(self m4: 1) m1'.
	classToRefactor new m3.

	self moveInActualScope: classToRefactor >> #m1.

	self assert: (classToRefactor sourceCodeAt: #m3) equals: 'm3 ^(self m4: 1) class m1'! !

!MoveToInstanceOrClassMethodInActualScopeTest methodsFor: 'tests' stamp: 'HAW 16/Sep/2026, 11:23:54 am (UTC)'!
test05VariableHoldingClassSendsToNewInstance

	| classToRefactor |

	classToRefactor := self createClassImplementingClassMethodSending: 'm3 | x | x := self class. ^x m1'.

	self moveInActualScope: classToRefactor class >> #m1.

	self assert: (classToRefactor sourceCodeAt: #m3) equals: 'm3 | x | x := self class. ^x new m1'.
	self assert: classToRefactor new m3 equals: 42! !

!MoveToInstanceOrClassMethodInActualScopeTest methodsFor: 'tests' stamp: 'HAW 16/Sep/2026, 11:23:54 am (UTC)'!
test06SelfClassSenderSendsToSelf

	| classToRefactor |

	classToRefactor := self createClassImplementingClassMethodSending: 'm3 ^self class m1'.

	self moveInActualScope: classToRefactor class >> #m1.

	self assert: (classToRefactor sourceCodeAt: #m3) equals: 'm3 ^self m1'! !

!MoveToInstanceOrClassMethodInActualScopeTest methodsFor: 'tests' stamp: 'HAW 16/Sep/2026, 11:23:54 am (UTC)'!
test07LiteralClassSenderInKindOfClassSendsToSelf

	| classToRefactor |

	classToRefactor := self
		createClassImplementingClassMethodSending: 'm3 ^' , self classToRefactorName , ' m1'.

	self moveInActualScope: classToRefactor class >> #m1.

	self assert: (classToRefactor sourceCodeAt: #m3) equals: 'm3 ^self m1'! !

!RemoveParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 2/Jan/2020, 9:33:01 am (UTC)'!
test01DoesNotChangePossibleMessageSendWhenInstructedToDoSo

	| classToRefactor oldSelector senderToChange refactor |

	oldSelector := #m1:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classToRefactor compile: 'm1: p1'.
	classToRefactor compile: senderToChange, ' | x | self m1: 1. false ifTrue: [ x m1: 1 ]'.
	classToRefactor new perform: senderToChange.

	refactor := RemoveParameterWithActualScope
		atIndex: 1
		named: 'p1'
		from: oldSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	refactor apply.

	self assert: (classToRefactor>>senderToChange) sourceCode equals: senderToChange, ' | x | self m1. false ifTrue: [ x m1: 1 ]'.
	! !

!RemoveParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 2/Jan/2020, 9:33:16 am (UTC)'!
test02CanNotRemoveParameterWithReceiverTypeOfMessageSendNotIncludedInImplementors

	| classToRefactor oldSelector senderToChange classOfOtherImplementor messageSendWithInvalidReceiverTypes |

	oldSelector := #m1:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: 'm1: p1'.
	classOfOtherImplementor compile: 'm1: p1'.
	classToRefactor compile: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x m1: 1'.
	classToRefactor new perform: senderToChange.

	self
		should: [
		 	RemoveParameterWithActualScope
				atIndex: 1
				named: 'p1'
				from: oldSelector
				implementors: { classToRefactor>>oldSelector }
				senders: { classToRefactor>>senderToChange }
				withPossibleMessageSends: false. ]
		raise: CanNotChangeSelectorWithNotIncludedTypes
		withExceptionDo: [ :anError |
			self assert: 1 equals: anError messageSendsWithInvalidReceiverTypes size.
			messageSendWithInvalidReceiverTypes := anError messageSendsWithInvalidReceiverTypes anyOne.
			self assert: classToRefactor>>senderToChange equals: messageSendWithInvalidReceiverTypes first.
			self assert: 'x' equals: messageSendWithInvalidReceiverTypes second receiver name.
			self assert: (messageSendWithInvalidReceiverTypes second selector isNamed: oldSelector).
			self assert: 1 equals: messageSendWithInvalidReceiverTypes third size.
			self assert: (messageSendWithInvalidReceiverTypes third includes: classOfOtherImplementor) ]
	! !

!RemoveParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 2/Jan/2020, 9:33:29 am (UTC)'!
test03RemovesParameterWhenReceiverTypeOfMessageSendIsSubtypeOfImplementorsType

	| classToRefactor oldSelector senderToChange refactor |

	oldSelector := #m1:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	self createClassNamed: self classOfOtherImplementorName subclassOf: classToRefactor.
	classToRefactor compile: 'm1: p1'.
	classToRefactor compile: senderToChange, ' | x | x := ', self classOfOtherImplementorName, ' new. x m1: 1'.
	classToRefactor new perform: senderToChange.

	refactor := RemoveParameterWithActualScope
		atIndex: 1
		named: 'p1'
		from: oldSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.
	refactor apply.

	self assert: (classToRefactor>>senderToChange) sourceCode equals: senderToChange, ' | x | x := ', self classOfOtherImplementorName, ' new. x m1'.! !

!RemoveParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 2/Jan/2020, 9:33:42 am (UTC)'!
test04RemovesParameterWhenReceiverTypeOfMessageSendIsEqualToImplementorsTypes

	| classToRefactor oldSelector senderToChange refactor classOfOtherImplementor |

	oldSelector := #m1:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: 'm1: p1'.
	classOfOtherImplementor compile: 'm1: p1'.
	classToRefactor compile: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x m1: 1'.
	classToRefactor new perform: senderToChange.

	refactor := RemoveParameterWithActualScope
		atIndex: 1
		named: 'p1'
		from: oldSelector
		implementors: { classToRefactor>>oldSelector.   classOfOtherImplementor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	refactor apply.

	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x m1'.! !

!RemoveParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 2/Jan/2020, 9:33:55 am (UTC)'!
test05RemovesParameterInDifferentMessageSendsWithReceiverTypeIsIncludedInImplementorsType

	| classToRefactor oldSelector senderToChange refactor classOfOtherImplementor |

	oldSelector := #m1:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: 'm1: p1'.
	classOfOtherImplementor compile: 'm1: p1'.
	classToRefactor compile: senderToChange, ' | x y | x := self. y := ', self classOfOtherImplementorName, ' new. x m1: 1. y m1: 1'.
	classToRefactor new perform: senderToChange.

	refactor := RemoveParameterWithActualScope
		atIndex: 1
		named: 'p1'
		from: oldSelector
		implementors: { classToRefactor>>oldSelector.   classOfOtherImplementor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	refactor apply.

	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' | x y | x := self. y := ', self classOfOtherImplementorName, ' new. x m1. y m1'! !

!RemoveParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 2/Jan/2020, 9:34:07 am (UTC)'!
test06RemovesParameterInDifferentMessageSendsWithReceiverTypeEqualToImplementorsType

	| classToRefactor oldSelector senderToChange refactor classOfOtherImplementor |

	oldSelector := #m1:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: 'm1: p1'.
	classOfOtherImplementor compile: 'm1: p1'.
	classToRefactor compile: senderToChange, ' | x y | x := y:= self. x := y := ', self classOfOtherImplementorName, ' new. x m1: 1. y m1: 1'.
	classToRefactor new perform: senderToChange.

	refactor := RemoveParameterWithActualScope
		atIndex: 1
		named: 'p1'
		from: oldSelector
		implementors: { classToRefactor>>oldSelector.   classOfOtherImplementor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	refactor apply.

	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' | x y | x := y:= self. x := y := ', self classOfOtherImplementorName, ' new. x m1. y m1'.! !

!RemoveParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 2/Jan/2020, 9:34:19 am (UTC)'!
test07RemovesParameterToPossibleMessageSendIfInstructedToDoSo

	| classToRefactor oldSelector senderToChange refactor |

	oldSelector := #m1:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classToRefactor compile: 'm1: p1'.
	classToRefactor compile: senderToChange, ' | x | self m1: 1. false ifTrue: [ x m1: 1]'.
	classToRefactor new perform: senderToChange.

	refactor := RemoveParameterWithActualScope
		atIndex: 1
		named: 'p1'
		from: oldSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: true.

	refactor apply.

	self assert: (classToRefactor>>senderToChange) sourceCode equals: senderToChange, ' | x | self m1. false ifTrue: [ x m1]'.
	! !

!RemoveParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 2/Jan/2020, 9:34:45 am (UTC)'!
test08RemovesParameterWithReceiverTypeOfMessageSendNotIncludedInImplementorsButSelectorNotImplementedInTypeHierarchy

	| classToRefactor oldSelector senderToChange newSelector classOfOtherImplementor rename |

	oldSelector := #m1:.
	newSelector := #m1.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classOfOtherImplementor compile: 'm1: p1'.
	classToRefactor compile: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x m1: 1'.
	classToRefactor new perform: senderToChange.

	rename := RemoveParameterWithActualScope
		atIndex: 1
		named: 'p1'
		from: oldSelector
		implementors: { classOfOtherImplementor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	rename apply.

	self deny: (classToRefactor canUnderstand: newSelector).
	self assert: (classOfOtherImplementor canUnderstand: newSelector).
	self deny: (classOfOtherImplementor canUnderstand: oldSelector).
	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x m1'.! !

!RemoveParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 2/Jan/2020, 9:34:57 am (UTC)'!
test09RemovesParameterOnlyToValidMessageSendWhenMoreSendsInSameMethod

	| classToRefactor oldSelector senderToChange newSelector classOfOtherImplementor rename |

	oldSelector := #m1:.
	newSelector := #m1.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: 'm1: p1'.
	classOfOtherImplementor compile: 'm1: p1'.
	classToRefactor compile: senderToChange, ' self m1: 1. ', self classOfOtherImplementorName, ' new m1: 1'.
	classToRefactor new perform: senderToChange.

	rename := RemoveParameterWithActualScope
		atIndex: 1
		named: 'p1'
		from: oldSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	rename apply.

	self assert: (classToRefactor canUnderstand: newSelector).
	self deny: (classToRefactor canUnderstand: oldSelector).
	self assert: (classOfOtherImplementor canUnderstand: oldSelector).
	self deny: (classOfOtherImplementor canUnderstand: newSelector).
	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' self m1. ', self classOfOtherImplementorName, ' new m1: 1' .! !

!RemoveParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 2/Jan/2020, 9:35:11 am (UTC)'!
test10UsesTheModifiedSourceCodeWhenRemovingParameterToMethodWithSureAndPossibleSenders

	| classToRefactor oldSelector senderToChange rename |

	oldSelector := #m1:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classToRefactor compile: 'm1: p1'.
	classToRefactor compile: senderToChange, ' |x| self m1: 1. x m1: 1'.

	rename :=RemoveParameterWithActualScope
		atIndex: 1
		named: 'p1'
		from: oldSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange. }
		withPossibleMessageSends: false.

	rename apply.

	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' |x| self m1. x m1: 1'.! !

!RemoveParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 2/Jan/2020, 9:35:30 am (UTC)'!
test11CanNotRemoveParameterWithReceiverTypeOfCascadeMessageSendNotIncludedInImplementors

	| classToRefactor oldSelector senderToChange classOfOtherImplementor messageSendWithInvalidReceiverTypes |

	oldSelector := #m1:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: 'm1: p1'.
	classOfOtherImplementor compile: 'm1: p1'.
	classToRefactor compile: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x m1: 1; printString'.
	classToRefactor new perform: senderToChange.

	self
		should: [
		 	RemoveParameterWithActualScope
				atIndex: 1
				named: 'p1'
				from: oldSelector
				implementors: { classToRefactor>>oldSelector }
				senders: { classToRefactor>>senderToChange }
				withPossibleMessageSends: false. ]
		raise: CanNotChangeSelectorWithNotIncludedTypes
		withExceptionDo: [ :anError |
			self assert: 1 equals: anError messageSendsWithInvalidReceiverTypes size.
			messageSendWithInvalidReceiverTypes := anError messageSendsWithInvalidReceiverTypes anyOne.
			self assert: classToRefactor>>senderToChange equals: messageSendWithInvalidReceiverTypes first.
			self assert: 'x' equals: messageSendWithInvalidReceiverTypes second receiverOrCascadeReceiver name.
			self assert: (messageSendWithInvalidReceiverTypes second selector isNamed: oldSelector).
			self assert: 1 equals: messageSendWithInvalidReceiverTypes third size.
			self assert: (messageSendWithInvalidReceiverTypes third includes: classOfOtherImplementor) ]
	! !

!RemoveParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 28/Oct/2019, 4:06:20 am (UTC)'!
test12SuperclassInstanceCreationMessagesShouldNotBeUsed

	| instanceCreationMethod |

	(RemoveParameter class organization listAtCategoryNamed: Categorizer instanceCreation) do: [ :anInstanceCreationSelector |
		instanceCreationMethod := RemoveParameterWithActualScope class compiledMethodAt: anInstanceCreationSelector ifAbsent: [ self fail ].
		self assert: (instanceCreationMethod sendsSelector: #shouldNotImplement) ]! !

!RemoveParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 2/Jan/2020, 9:35:59 am (UTC)'!
test13RemovesOtherThanLastParameterCorrectly

	| classToRefactor oldSelector senderToChange refactor |

	oldSelector := #m1:m2:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	self createClassNamed: self classOfOtherImplementorName subclassOf: classToRefactor.
	classToRefactor compile: 'm1: p1 m2: p2'.
	classToRefactor compile: senderToChange, ' self m1: 1 m2: 2'.
	classToRefactor new perform: senderToChange.

	refactor := RemoveParameterWithActualScope
		atIndex: 1
		named: 'p1'
		from: oldSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.
	refactor apply.

	self assert: (classToRefactor>>senderToChange) sourceCode equals: senderToChange, ' self m2: 2'.! !

!RemoveParameterWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 14/Sep/2026, 9:06:01 pm (UTC)'!
test14TheParenthesesOfASendOutsideTheScopeAreKept

	| classToRefactor oldSelector senderToChange classOfOtherImplementor refactoring |

	oldSelector := #m1:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: 'm1: p1'.
	classOfOtherImplementor compile: 'm1: p1'.
	classToRefactor compile: senderToChange, ' self m1: (self m1: 1). ', self classOfOtherImplementorName, ' new m1: (', self classOfOtherImplementorName, ' new m1: 1)'.
	classToRefactor new perform: senderToChange.

	refactoring := RemoveParameterWithActualScope
		atIndex: 1
		named: 'p1'
		from: oldSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.
	refactoring apply.

	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' self m1. ', self classOfOtherImplementorName, ' new m1: (', self classOfOtherImplementorName, ' new m1: 1)'! !

!RemoveParameterWithActualScopeTest methodsFor: 'class factory' stamp: 'HAW 18/Aug/2019, 3:02:24 pm (UTC)'!
classOfOtherImplementorName

	^#ClassOfSender! !

!RemoveParameterWithActualScopeTest methodsFor: 'class factory' stamp: 'HAW 18/Aug/2019, 3:02:41 pm (UTC)'!
classToRefactorName

	^#ClassToRemoveParameter! !

!RenameSelectorWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 14/Mar/2019, 4:45:13 pm (UTC)'!
test01DoesNotRenamesPossibleMessageSendWhenInstructedToDoSo

	| classToRefactor oldSelector senderToChange newSelector refactor |

	oldSelector := #m1.
	newSelector := #m2.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classToRefactor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x | self ', oldSelector, '. false ifTrue: [ x ', oldSelector, ' ]'.
	classToRefactor new perform: senderToChange.

	refactor := RenameSelectorWithActualScope
		from: oldSelector
		to: newSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	refactor apply.

	self assert: (classToRefactor>>senderToChange) sourceCode equals: senderToChange, ' | x | self ', newSelector, '. false ifTrue: [ x ', oldSelector, ' ]'.
	! !

!RenameSelectorWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 27/Mar/2019, 6:39:33 pm (UTC)'!
test02CanNotRenameWithReceiverTypeOfMessageSendNotIncludedInImplementors

	| classToRefactor oldSelector senderToChange newSelector classOfOtherImplementor messageSendWithInvalidReceiverTypes |

	oldSelector := #m1.
	newSelector := #m2.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: oldSelector asString.
	classOfOtherImplementor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x ', oldSelector.
	classToRefactor new perform: senderToChange.

	self
		should: [
		 	RenameSelectorWithActualScope
				from: oldSelector
				to: newSelector
				implementors: { classToRefactor>>oldSelector }
				senders: { classToRefactor>>senderToChange }
				withPossibleMessageSends: false. ]
		raise: CanNotChangeSelectorWithNotIncludedTypes
		withExceptionDo: [ :anError |
			self assert: 1 equals: anError messageSendsWithInvalidReceiverTypes size.
			messageSendWithInvalidReceiverTypes := anError messageSendsWithInvalidReceiverTypes anyOne.
			self assert: classToRefactor>>senderToChange equals: messageSendWithInvalidReceiverTypes first.
			self assert: 'x' equals: messageSendWithInvalidReceiverTypes second receiver name.
			self assert: (messageSendWithInvalidReceiverTypes second selector isNamed: oldSelector).
			self assert: 1 equals: messageSendWithInvalidReceiverTypes third size.
			self assert: (messageSendWithInvalidReceiverTypes third includes: classOfOtherImplementor) ]
	! !

!RenameSelectorWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 14/Mar/2019, 4:56:43 pm (UTC)'!
test03RenamesWhenReceiverTypeOfMessageSendIsSubtypeOfImplementorsType

	| classToRefactor oldSelector senderToChange newSelector refactor |

	oldSelector := #m1.
	newSelector := #m2.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	self createClassNamed: self classOfOtherImplementorName subclassOf: classToRefactor.
	classToRefactor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x | x := ', self classOfOtherImplementorName, ' new. x ', oldSelector.
	classToRefactor new perform: senderToChange.

	refactor := RenameSelectorWithActualScope
		from: oldSelector
		to: newSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	refactor apply.

	self assert: (classToRefactor>>senderToChange) sourceCode equals: senderToChange, ' | x | x := ', self classOfOtherImplementorName, ' new. x ', newSelector.! !

!RenameSelectorWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 27/Mar/2019, 6:39:25 pm (UTC)'!
test04RenamesWhenReceiverTypeOfMessageSendIsEqualToImplementorsTypes

	| classToRefactor oldSelector senderToChange newSelector refactor classOfOtherImplementor |

	oldSelector := #m1.
	newSelector := #m2.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: oldSelector asString.
	classOfOtherImplementor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x ', oldSelector.
	classToRefactor new perform: senderToChange.

	refactor := RenameSelectorWithActualScope
		from: oldSelector
		to: newSelector
		implementors: { classToRefactor>>oldSelector.   classOfOtherImplementor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	refactor apply.

	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x ', newSelector .! !

!RenameSelectorWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 27/Mar/2019, 6:39:20 pm (UTC)'!
test05RenamesDifferentMessageSendsWithReceiverTypeIsIncludedInImplementorsType

	| classToRefactor oldSelector senderToChange newSelector refactor classOfOtherImplementor |

	oldSelector := #m1.
	newSelector := #m2.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: oldSelector asString.
	classOfOtherImplementor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x y | x := self. y := ', self classOfOtherImplementorName, ' new. x ', oldSelector, '. y ', oldSelector.
	classToRefactor new perform: senderToChange.

	refactor := RenameSelectorWithActualScope
		from: oldSelector
		to: newSelector
		implementors: { classToRefactor>>oldSelector.   classOfOtherImplementor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	refactor apply.

	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' | x y | x := self. y := ', self classOfOtherImplementorName, ' new. x ', newSelector, '. y ', newSelector.! !

!RenameSelectorWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 27/Mar/2019, 6:39:14 pm (UTC)'!
test06RenamesDifferentMessageSendsWithReceiverTypeEqualToImplementorsType

	| classToRefactor oldSelector senderToChange newSelector refactor classOfOtherImplementor |

	oldSelector := #m1.
	newSelector := #m2.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: oldSelector asString.
	classOfOtherImplementor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x y | x := y:= self. x := y := ', self classOfOtherImplementorName, ' new. x ', oldSelector, '. y ', oldSelector.
	classToRefactor new perform: senderToChange.

	refactor := RenameSelectorWithActualScope
		from: oldSelector
		to: newSelector
		implementors: { classToRefactor>>oldSelector.   classOfOtherImplementor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	refactor apply.

	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' | x y | x := y:= self. x := y := ', self classOfOtherImplementorName, ' new. x ', newSelector, '. y ', newSelector.! !

!RenameSelectorWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 14/Mar/2019, 4:55:08 pm (UTC)'!
test07RenamePossibleMessageSendIfInstructedToDoSo

	| classToRefactor oldSelector senderToChange newSelector refactor |

	oldSelector := #m1.
	newSelector := #m2.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classToRefactor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x | self ', oldSelector, '. false ifTrue: [ x ', oldSelector, ' ]'.
	classToRefactor new perform: senderToChange.

	refactor := RenameSelectorWithActualScope
		from: oldSelector
		to: newSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: true.

	refactor apply.

	self assert: (classToRefactor>>senderToChange) sourceCode equals: senderToChange, ' | x | self ', newSelector, '. false ifTrue: [ x ', newSelector, ' ]'.
	! !

!RenameSelectorWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 27/Mar/2019, 6:38:16 pm (UTC)'!
test08RenamesWithReceiverTypeOfMessageSendNotIncludedInImplementorsButSelectorNotImplementedInTypeHierarchy

	| classToRefactor oldSelector senderToChange newSelector classOfOtherImplementor rename |

	oldSelector := #m1.
	newSelector := #m2.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classOfOtherImplementor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x ', oldSelector.
	classToRefactor new perform: senderToChange.

	rename := RenameSelectorWithActualScope
		from: oldSelector
		to: newSelector
		implementors: { classOfOtherImplementor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	rename apply.

	self deny: (classToRefactor canUnderstand: newSelector).
	self assert: (classOfOtherImplementor canUnderstand: newSelector).
	self deny: (classOfOtherImplementor canUnderstand: oldSelector).
	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x ', newSelector.! !

!RenameSelectorWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 18/Aug/2019, 10:29:55 pm (UTC)'!
test09RenamesOnlyValidMessageSendWhenMoreSendsInSameMethod

	| classToRefactor oldSelector senderToChange newSelector classOfOtherImplementor rename |

	oldSelector := #m1.
	newSelector := #m2.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: oldSelector asString.
	classOfOtherImplementor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' self ', oldSelector, '. ', self classOfOtherImplementorName, ' new ', oldSelector.
	classToRefactor new perform: senderToChange.

	rename := RenameSelectorWithActualScope
		from: oldSelector
		to: newSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.

	rename apply.

	self assert: (classToRefactor canUnderstand: newSelector).
	self deny: (classToRefactor canUnderstand: oldSelector).
	self assert: (classOfOtherImplementor canUnderstand: oldSelector).
	self deny: (classOfOtherImplementor canUnderstand: newSelector).
	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' self ', newSelector, '. ', self classOfOtherImplementorName, ' new ', oldSelector.! !

!RenameSelectorWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 18/Aug/2019, 2:50:06 pm (UTC)'!
test10UsesTheModifiedSourceCodeWhenRenamingAMethodWithSureAndPossibleSenders

	| classToRefactor oldSelector senderToChange newSelector rename |

	oldSelector := #m1.
	newSelector := #m2.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classToRefactor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' |x| self ', oldSelector, '. x ', oldSelector.

	rename := RenameSelectorWithActualScope
		from: oldSelector
		to: newSelector
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange.  }
		withPossibleMessageSends: false.

	rename apply.

	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' |x| self ', newSelector, '. x ', oldSelector.! !

!RenameSelectorWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 10/Aug/2019, 9:03:33 pm (UTC)'!
test11CanNotRenameWithReceiverTypeOfCascadeMessageSendNotIncludedInImplementors

	| classToRefactor oldSelector senderToChange newSelector classOfOtherImplementor messageSendWithInvalidReceiverTypes |

	oldSelector := #m1.
	newSelector := #m2.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: oldSelector asString.
	classOfOtherImplementor compile: oldSelector asString.
	classToRefactor compile: senderToChange, ' | x | x := self. x := ', self classOfOtherImplementorName, ' new. x ', oldSelector, '; printString'.
	classToRefactor new perform: senderToChange.

	self
		should: [
		 	RenameSelectorWithActualScope
				from: oldSelector
				to: newSelector
				implementors: { classToRefactor>>oldSelector }
				senders: { classToRefactor>>senderToChange }
				withPossibleMessageSends: false. ]
		raise: CanNotChangeSelectorWithNotIncludedTypes
		withExceptionDo: [ :anError |
			self assert: 1 equals: anError messageSendsWithInvalidReceiverTypes size.
			messageSendWithInvalidReceiverTypes := anError messageSendsWithInvalidReceiverTypes anyOne.
			self assert: classToRefactor>>senderToChange equals: messageSendWithInvalidReceiverTypes first.
			self assert: 'x' equals: messageSendWithInvalidReceiverTypes second receiverOrCascadeReceiver name.
			self assert: (messageSendWithInvalidReceiverTypes second selector isNamed: oldSelector).
			self assert: 1 equals: messageSendWithInvalidReceiverTypes third size.
			self assert: (messageSendWithInvalidReceiverTypes third includes: classOfOtherImplementor) ]
	! !

!RenameSelectorWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 28/Oct/2019, 4:06:37 am (UTC)'!
test12SuperclassInstanceCreationMessagesShouldNotBeUsed

	| instanceCreationMethod |

	(ChangeSelectorKeepingParameters class organization listAtCategoryNamed: Categorizer instanceCreation) do: [ :anInstanceCreationSelector |
		instanceCreationMethod := RenameSelectorWithActualScope class compiledMethodAt: anInstanceCreationSelector ifAbsent: [ self fail ].
		self assert: (instanceCreationMethod sendsSelector: #shouldNotImplement) ]! !

!RenameSelectorWithActualScopeTest methodsFor: 'tests' stamp: 'HAW 15/Sep/2026, 12:18:17 am (UTC)'!
test13TheParenthesesOfASendOutsideTheScopeAreKept

	| classToRefactor oldSelector senderToChange classOfOtherImplementor rename |

	oldSelector := #abc:.
	senderToChange := #m3.

	classToRefactor := self createClassNamed: self classToRefactorName.
	classOfOtherImplementor := self
		createClassNamed: self classOfOtherImplementorName.
	classToRefactor compile: 'abc: aParameter ^aParameter'.
	classOfOtherImplementor compile: 'abc: aParameter ^aParameter'.
	classToRefactor compile: senderToChange, ' ^{ (self abc: 1). (', self classOfOtherImplementorName, ' new abc: 1) }'.
	classToRefactor new perform: senderToChange.

	rename := RenameSelectorWithActualScope
		from: oldSelector
		to: #&&
		implementors: { classToRefactor>>oldSelector }
		senders: { classToRefactor>>senderToChange }
		withPossibleMessageSends: false.
	rename apply.

	self
		assert: (classToRefactor>>senderToChange) sourceCode
		equals: senderToChange, ' ^{ self && 1. (', self classOfOtherImplementorName, ' new abc: 1) }'! !

!RenameSelectorWithActualScopeTest methodsFor: 'class factory' stamp: 'HAW 14/Mar/2019, 12:40:22 pm (UTC)'!
classOfOtherImplementorName

	^#ClassOfSender! !

!RenameSelectorWithActualScopeTest methodsFor: 'class factory' stamp: 'HAW 14/Mar/2019, 12:23:03 pm (UTC)'!
classToRefactorName

	^#ClassToRenameSelector! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
test01TypeCastIfTrueCorrectlyAppliesCastedType

	self
		withMessageName: #typeCastIfTrue
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types first equals: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
test02_1TypeCastIfFalseReturnsAllTypesWhenBlockIsVariable

	"When the visitor goes through the block there is no context yet: nothing tells that the if will evaluate that block."

	self
		withMessageName: #typeCastIfFalseWithBlockVariable
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 3.
			self assert: types includes: OrderedCollection.
			self assert: types includes: String.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
test02TypeCastIfFalseReturnsAllTypesButRejected

	self
		withMessageName: #typeCastIfFalse
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: OrderedCollection.
			self assert: types includes: String ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
test03TypeCastIfFalseNestedReturnsAllTypesButRejected

	self
		withMessageName: #typeCastIfFalseNested
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 not. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: True ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
test04TypeCastIfFalseIfTrueReturnsTypesCorrectlyForEachBlock

	self
		withMessageName: #typeCastIfFalseIfTrue
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: OrderedCollection.
			self assert: types includes: String ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
test05TypeCastIfTrueIfFalseReturnsAllTypesWhenVariableIsNotAffectedByCondition

	#('[ v2 year. ]' '[ v2 month. ]') do: [ :aBlockSourceCode |
		self
			withMessageName: #typeCastIfTrueIfFalseManyVariables
			calculateTypesOfNode: 'v2'
			withinBlockWithCode: aBlockSourceCode
			asserting: [ :types |
				self assert: types size equals: 2.
				self assert: types includes: Date.
				self assert: types includes: SmallInteger ] ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
test06TypeCastIfTrueIfFalseOverDifferentNodesGivesRightContextToEach

	| blockSourceCode |

	blockSourceCode := '[
	v2 month.
	v1 asFloat. ]'.

	self
		withMessageName: #typeCastIfTrueIfFalseNestedManyVariables
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: blockSourceCode
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ].
	self
		withMessageName: #typeCastIfTrueIfFalseNestedManyVariables
		calculateTypesOfNode: 'v2'
		withinBlockWithCode: blockSourceCode
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: Date ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 10:06:03 pm (UTC)'!
test07_1TypeCastInIfTrueCastsTheClassOfTheVariableToTheMetaclass

	self
		withMessageName: #typeCastForParseNodeClassIfTrue
		calculateTypesOfNode: '{v1 class}'
		withinBlockWithCode: '[ v1 class. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger class ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
test07TypeCastAppliesCorrectlyToParseNodeClass

	self
		withMessageName: #typeCastForParseNodeClass
		calculateTypesOfNode: '{v1 class}'
		withinBlockWithCode: '[ v1 class. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: Date class ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
test08TypeCastAppliesCorrectlyToMessageNodeSelector

	self
		withMessageName: #typeCastIfFalse
		calculateTypesOfNode: '{v1 isEmpty}'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: False.
			self assert: types includes: True ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
test09TypeCastAppliesCorrectlyWhenItBeginsWithClassInCondition

	self
		withMessageName: #typeCastLiteralFirstThenObject
		calculateTypesOfNode: 'instance1'
		withinBlockWithCode: '[ instance1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: String ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:50:59 pm (UTC)'!
test10TypeCastDistinctIfTrueReturnsAllTypesButRejected

	self
		withMessageName: #typeCastDistinctIfTrue
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: OrderedCollection.
			self assert: types includes: String ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:50:59 pm (UTC)'!
test11TypeCastDistinctAppliesCorrectlyWhenItBeginsWithClassInCondition

	self
		withMessageName: #typeCastDistinctLiteralFirstThenObject
		calculateTypesOfNode: 'instance1'
		withinBlockWithCode: '[ instance1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: OrderedCollection ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:50:59 pm (UTC)'!
test12TypeCastNegatedIfFalseCorrectlyAppliesCastedType

	self
		withMessageName: #typeCastNegatedIfFalse
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types first equals: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:51:50 pm (UTC)'!
test13TypeCastNegatedAppliesCorrectlyWhenItBeginsWithClassInCondition

	self
		withMessageName: #typeCastNegatedLiteralFirstThenObject
		calculateTypesOfNode: 'instance1'
		withinBlockWithCode: '[ instance1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: OrderedCollection ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:51:50 pm (UTC)'!
test14TypeCastDistinctNegatedIfTrueReturnsCastedType

	self
		withMessageName: #typeCastDistinctNegatedIfTrue
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:51:50 pm (UTC)'!
test15TypeCastDistinctNegatedAppliesCorrectlyWhenItBeginsWithClassInCondition

	self
		withMessageName: #typeCastDistinctNegatedLiteralFirstThenObject
		calculateTypesOfNode: 'instance1'
		withinBlockWithCode: '[ instance1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: String ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:53:19 pm (UTC)'!
test16_1TypeCastObjectClassNameCastCorrectly

	self
		withMessageName: #typeCastObjectClassNameEqualsClassName
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: String.
			self assert: types includes: OrderedCollection ].
	self
		withMessageName: #typeCastObjectClassNameEqualsClassName
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:54:29 pm (UTC)'!
test16_2TypeCastObjectClassSymbolCastCorrectly

	self
		withMessageName: #typeCastObjectClassNameEqualsClassSymbol
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: String.
			self assert: types includes: OrderedCollection ].
	self
		withMessageName: #typeCastObjectClassNameEqualsClassSymbol
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:54:29 pm (UTC)'!
test16_3TypeCastObjectClassToNonexistentSymbolDoesNotApplyContext

	self deny: (Smalltalk includesKey: #DONTCREATETHISCLASSPLEASE).

	#('[ v1 isEmpty. ]' '[ v1 factorial. ]') do: [ :aBlockSourceCode |
		self
			withMessageName: #typeCastObjectClassNameEqualsNonexistentClassSymbol
			calculateTypesOfNode: 'v1'
			withinBlockWithCode: aBlockSourceCode
			asserting: [ :types |
				self assert: types size equals: 3.
				self assert: types includes: SmallInteger.
				self assert: types includes: String.
				self assert: types includes: OrderedCollection ] ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 10:08:53 pm (UTC)'!
test16_4TypeCastClassNameToObjectClassNameCastCorrectly

	self
		withMessageName: #typeCastClassNameEqualsObjectClassName
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: String.
			self assert: types includes: OrderedCollection ].
	self
		withMessageName: #typeCastClassNameEqualsObjectClassName
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 10:08:53 pm (UTC)'!
test16_5TypeCastClassSymbolToObjectClassNameCastCorrectly

	self
		withMessageName: #typeCastClassSymbolEqualsObjectClassName
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: String.
			self assert: types includes: OrderedCollection ].
	self
		withMessageName: #typeCastClassSymbolEqualsObjectClassName
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 10:08:53 pm (UTC)'!
test16_6TypeCastClassNameDistinctToObjectClassNameCastCorrectly

	self
		withMessageName: #typeCastClassNameDistinctObjectClassName
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: String.
			self assert: types includes: OrderedCollection ].
	self
		withMessageName: #typeCastClassNameDistinctObjectClassName
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 10:08:53 pm (UTC)'!
test16_7TypeCastObjectClassDistinctSymbolCastCorrectly

	self
		withMessageName: #typeCastObjectClassNameDistinctClassSymbol
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: String.
			self assert: types includes: OrderedCollection ].
	self
		withMessageName: #typeCastObjectClassNameDistinctClassSymbol
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 10:08:08 pm (UTC)'!
test16_8TypeCastObjectClassNameToTheNameOfAnObjectDoesNotApplyContext

	#('[ v1 isEmpty. ]' '[ v1 factorial. ]') do: [ :aBlockSourceCode |
		self
			withMessageName: #typeCastObjectClassNameEqualsNameOfAnObject
			calculateTypesOfNode: 'v1'
			withinBlockWithCode: aBlockSourceCode
			asserting: [ :types |
				self assert: types size equals: 2.
				self assert: types includes: SmallInteger.
				self assert: types includes: String ] ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 10:08:08 pm (UTC)'!
test16_9TypeCastTheNameOfAnObjectToObjectClassNameDoesNotApplyContext

	#('[ v1 isEmpty. ]' '[ v1 factorial. ]') do: [ :aBlockSourceCode |
		self
			withMessageName: #typeCastNameOfAnObjectEqualsObjectClassName
			calculateTypesOfNode: 'v1'
			withinBlockWithCode: aBlockSourceCode
			asserting: [ :types |
				self assert: types size equals: 2.
				self assert: types includes: SmallInteger.
				self assert: types includes: String ] ]! !

!TypesWithContextAppliersTest methodsFor: 'equals class type context' stamp: 'HAW 29/Dec/2026, 9:51:50 pm (UTC)'!
test16TypeCastManyNegationsCastCorrectly

	self
		withMessageName: #typeCastManyNegations
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: String.
			self assert: types includes: OrderedCollection ]! !

!TypesWithContextAppliersTest methodsFor: 'methods and block nodes' stamp: 'HAW 30/Dec/2026, 5:55:07 pm (UTC)'!
nodeWithSourceCode: aSourceCode on: aMethodNode

	| sourceRanges |

	sourceRanges := aMethodNode encoder completeSourceRangesBasedOn: aMethodNode sourceText.

	^sourceRanges keys
		detect: [ :aNode | aNode printSourceCode = aSourceCode ]
		ifNone: [ self failWith: 'Node not found' ]! !

!TypesWithContextAppliersTest methodsFor: 'methods and block nodes' stamp: 'HAW 30/Dec/2026, 5:55:07 pm (UTC)'!
withMessageName: aMethodSelector calculateTypesOfNode: aNodeName atStatementWithCode: aStatementSourceCode asserting: anAssertionBlock

	self
		withMessageName: aMethodSelector
		calculateTypesOfNode: aNodeName
		withinNodeWithCode: aStatementSourceCode
		asserting: anAssertionBlock! !

!TypesWithContextAppliersTest methodsFor: 'methods and block nodes' stamp: 'HAW 30/Dec/2026, 5:55:07 pm (UTC)'!
withMessageName: aMethodSelector calculateTypesOfNode: aNodeName withinBlockWithCode: aBlockSourceCode asserting: anAssertionBlock

	self
		withMessageName: aMethodSelector
		calculateTypesOfNode: aNodeName
		withinNodeWithCode: aBlockSourceCode
		asserting: anAssertionBlock! !

!TypesWithContextAppliersTest methodsFor: 'methods and block nodes' stamp: 'HAW 30/Dec/2026, 6:17:12 pm (UTC)'!
withMessageName: aMethodSelector calculateTypesOfNode: aNodeName withinNodeWithCode: aSourceCode asserting: anAssertionBlock

	self
		withMessageName: aMethodSelector
		calculateTypesOfNode: aNodeName
		withinNodeWithCode: aSourceCode
		assertingTypesAndIncompleteTypeInfo: [ :types :incompleteTypeInfoReasons | anAssertionBlock value: types ]! !

!TypesWithContextAppliersTest methodsFor: 'methods and block nodes' stamp: 'HAW 30/Dec/2026, 6:17:12 pm (UTC)'!
withMessageName: aMethodSelector calculateTypesOfNode: aNodeName withinNodeWithCode: aSourceCode assertingTypesAndIncompleteTypeInfo: anAssertionBlock

	| compiledMethod methodNode incompleteTypeInfoReasons types |

	compiledMethod := self withPerformingCompiledMethodName: aMethodSelector.
	methodNode := compiledMethod methodNode.
	incompleteTypeInfoReasons := OrderedCollection new.
	types := compiledMethod
		typesOf: (methodNode variableNodeNamed: aNodeName)
		withNode: methodNode
		within: (self nodeWithSourceCode: aSourceCode on: methodNode)
		addingIncompleteTypeInfoTo: incompleteTypeInfoReasons.

	anAssertionBlock value: types value: incompleteTypeInfoReasons! !

!TypesWithContextAppliersTest methodsFor: 'methods and block nodes' stamp: 'HAW 30/Dec/2026, 6:48:26 pm (UTC)'!
withMessageName: aMethodSelector liveTypeOfNode: aNodeName withinNodeWithCode: aSourceCode

	| compiledMethod methodNode |

	compiledMethod := self withPerformingCompiledMethodName: aMethodSelector.
	methodNode := compiledMethod methodNode.

	^compiledMethod
		liveTypeOf: (methodNode variableNodeNamed: aNodeName)
		withNode: methodNode
		within: (self nodeWithSourceCode: aSourceCode on: methodNode)
		addingIncompleteTypeInfoTo: OrderedCollection new! !

!TypesWithContextAppliersTest methodsFor: 'methods and block nodes' stamp: 'HAW 29/Dec/2026, 9:49:14 pm (UTC)'!
withPerformingCompiledMethodName: aMethodSelector

	TypesWithContextAppliersTestMethods new perform: aMethodSelector.

	^TypesWithContextAppliersTestMethods >> aMethodSelector! !

!TypesWithContextAppliersTest methodsFor: 'general cases' stamp: 'HAW 29/Dec/2026, 10:09:54 pm (UTC)'!
test17BranchesAsMessageReceiverAreCorrectlyCasted

	| blockSourceCode |

	blockSourceCode := '[
	v1 factorial.
	self. ]'.

	self
		withMessageName: #typeCastWithBranchAsMessageReceiver
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: blockSourceCode
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'general cases' stamp: 'HAW 29/Dec/2026, 10:09:54 pm (UTC)'!
test18BranchesAsMessageArgumentAreCorrectlyCasted

	self
		withMessageName: #typeCastWithBranchAsMessageArgument
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'general cases' stamp: 'HAW 29/Dec/2026, 10:07:11 pm (UTC)'!
test24_1ConditionThatIsNotCastingInsideATypeCastPreservesTheCastedType

	self
		withMessageName: #branchWithNoEffectOverVariablesInsideATypeCast
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'general cases' stamp: 'HAW 29/Dec/2026, 10:07:11 pm (UTC)'!
test24_2BlockAfterAConditionThatIsNotCastingInsideATypeCastPreservesTheCastedType

	self
		withMessageName: #branchWithNoEffectOverVariablesInsideATypeCast
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 sqrt. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'general cases' stamp: 'HAW 30/Dec/2026, 12:41:24 pm (UTC)'!
test24WhenConditionIsNotCastingPreservePreviousTypes

	self
		withMessageName: #branchWithNoEffectOverVariables
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: SmallInteger.
			self assert: types includes: Date ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to literal type context' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
test19ObjectEqualsToLiteralIfFalseReturnsPreviousTypes

	self
		withMessageName: #typeCastEqualsToLiteralIfFalse
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 3.
			self assert: types includes: OrderedCollection.
			self assert: types includes: String.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to literal type context' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
test20ObjectEqualsToLiteralIfTrueReturnsLiteralType

	self
		withMessageName: #typeCastEqualsToLiteralIfTrue
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 + 10. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to literal type context' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
test21ObjectDistinctToLiteralCastCorrectlyBothBranches

	self
		withMessageName: #typeCastDistinctToLiteral
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 + 10. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ].
	self
		withMessageName: #typeCastDistinctToLiteral
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 + 5. ]'
		asserting: [ :types |
			self assert: types size equals: 3.
			self assert: types includes: SmallInteger.
			self assert: types includes: OrderedCollection.
			self assert: types includes: String ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to literal type context' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
test22LiteralEqualsToObjectIfTrueReturnsLiteralType

	self
		withMessageName: #typeCastLiteralEqualsToObjectIfTrue
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 + 10. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to literal type context' stamp: 'HAW 30/Dec/2026, 12:41:24 pm (UTC)'!
test23LiteralDistinctToObjectCastCorrectlyBothBranches

	self
		withMessageName: #typeCastLiteralDistinctToObject
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 + 10. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ].
	self
		withMessageName: #typeCastLiteralDistinctToObject
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 + 5. ]'
		asserting: [ :types |
			self assert: types size equals: 3.
			self assert: types includes: SmallInteger.
			self assert: types includes: OrderedCollection.
			self assert: types includes: String ]! !

!TypesWithContextAppliersTest methodsFor: 'isKindOf context' stamp: 'HAW 30/Dec/2026, 12:42:17 pm (UTC)'!
test25_1IsKindOfCastsAndRejectsTheClassOfTheVariableToo

	self
		withMessageName: #isKindOfCastForParseNodeClass
		calculateTypesOfNode: '{v1 class}'
		withinBlockWithCode: '[ v1 class. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: String class ].
	self
		withMessageName: #isKindOfCastForParseNodeClass
		calculateTypesOfNode: '{v1 class}'
		withinBlockWithCode: '[ v1 class name. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: OrderedCollection class ]! !

!TypesWithContextAppliersTest methodsFor: 'isKindOf context' stamp: 'HAW 30/Dec/2026, 12:42:17 pm (UTC)'!
test25IsKindOfForChildTypesFixesType

	self
		withMessageName: #isKindOfCastForChildType
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 first. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: String ].
	self
		withMessageName: #isKindOfCastForChildType
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: OrderedCollection ]! !

!TypesWithContextAppliersTest methodsFor: 'isKindOf context' stamp: 'HAW 30/Dec/2026, 12:43:12 pm (UTC)'!
test26IsKindOfCastingSupertypeKeepsSubtypes

	self
		withMessageName: #isKindOfCastForSupertype
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isSequenceable. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: Array.
			self assert: types includes: OrderedCollection ]! !

!TypesWithContextAppliersTest methodsFor: 'isKindOf context' stamp: 'HAW 30/Dec/2026, 12:43:12 pm (UTC)'!
test27IsKindOfRejectingSupertypeExcludeAllSubtypes

	self
		withMessageName: #isKindOfRejectForSupertype
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
test28_1IsIsTypeMessageReturnsOriginalTypesWhenSubclassesOfCastType

	self
		withMessageName: #isIsMessageCastWithSubclasses
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: Array.
			self assert: types includes: OrderedCollection ]! !

!TypesWithContextAppliersTest methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
test28IsIsTypeMessageCastType

	self
		withMessageName: #isIsMessageCast
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: Integer ]! !

!TypesWithContextAppliersTest methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
test29IsIsTypeMessageWhenRejectingTypeShouldFilter

	self
		withMessageName: #isIsMessageReject
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
test30IsIsTypeMessageOnDifferentVariableShouldNotFilter

	self
		withMessageName: #isIsMessageOnADifferentVariable
		calculateTypesOfNode: 'instance1'
		withinBlockWithCode: '[ instance1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: OrderedCollection.
			self assert: types includes: String ]! !

!TypesWithContextAppliersTest methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 2:15:38 pm (UTC)'!
test31_1IsTypeMessageRedefinedInMiddleClassAffectsItsSubclasses

	self
		withMessageName: #isIsMessageOverriddenOnSubclass
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 someMessage. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: ContextAppliersTestLeafClassB ].
	self
		withMessageName: #isIsMessageOverriddenOnSubclass
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 anotherMessage. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: ContextAppliersTestLeafClassA ]! !

!TypesWithContextAppliersTest methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
test31_2IsTypeMessageNotAnsweredWithALiteralBooleanKeepsTheTypes

	#('[ v1 size. ]' '[ v1 first. ]') do: [ :aBlockSourceCode |
		self
			withMessageName: #isIsMessageNotAnsweredWithALiteralBoolean
			calculateTypesOfNode: 'v1'
			withinBlockWithCode: aBlockSourceCode
			asserting: [ :types |
				self assert: types size equals: 2.
				self assert: types includes: OrderedCollection.
				self assert: types includes: String ] ]! !

!TypesWithContextAppliersTest methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
test31_3IsTypeMessageNotUnderstoodByATypeLeavesThatTypeOut

	#('[ v1 size. ]' '[ v1 first. ]') do: [ :aBlockSourceCode |
		self
			withMessageName: #isIsMessageNotUnderstoodByAType
			calculateTypesOfNode: 'v1'
			withinBlockWithCode: aBlockSourceCode
			asserting: [ :types |
				self assert: types size equals: 1.
				self assert: types includes: String ] ]! !

!TypesWithContextAppliersTest methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 3:17:12 pm (UTC)'!
test31_4IsTypeMessageCastsAndRejectsTheClassOfTheVariableToo

	self
		withMessageName: #isIsMessageCastForParseNodeClass
		calculateTypesOfNode: '{v1 class}'
		withinBlockWithCode: '[ v1 class. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: String class ].
	self
		withMessageName: #isIsMessageCastForParseNodeClass
		calculateTypesOfNode: '{v1 class}'
		withinBlockWithCode: '[ v1 class name. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: OrderedCollection class ]! !

!TypesWithContextAppliersTest methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 9:34:48 pm (UTC)'!
test31_5UnaryMessageAnsweredWithALiteralBooleanIsATypeTestToo

	self
		withMessageName: #unaryMessageAnsweredWithALiteralBoolean
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 someMessage. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: ContextAppliersTestLeafClassB ].
	self
		withMessageName: #unaryMessageAnsweredWithALiteralBoolean
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 anotherMessage. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: ContextAppliersTestLeafClassA ]! !

!TypesWithContextAppliersTest methodsFor: 'isType message context' stamp: 'HAW 30/Dec/2026, 12:44:31 pm (UTC)'!
test31IsIsTypeMessageOnDifferentTypesShouldRemoveAll

	self
		withMessageName: #isIsMessageDifferentTypes
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: Integer ].
	self
		withMessageName: #isIsMessageDifferentTypes
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: OrderedCollection.
			self assert: types includes: String ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to nil type context' stamp: 'HAW 30/Dec/2026, 2:16:09 pm (UTC)'!
test32IsNilMessageIfTrueCastToNil

	self
		withMessageName: #isNilMessageCast
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 := Array new. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: UndefinedObject ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to nil type context' stamp: 'HAW 30/Dec/2026, 2:16:09 pm (UTC)'!
test33ObjectEqualsToNilCastToNil

	self
		withMessageName: #typeCastEqualsNil
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 subclasses. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: UndefinedObject ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to nil type context' stamp: 'HAW 30/Dec/2026, 2:17:04 pm (UTC)'!
test34ObjectEqualsToNilIfFalseRejectsNilType

	self
		withMessageName: #typeCastEqualsNilIfFalse
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: Array ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to nil type context' stamp: 'HAW 30/Dec/2026, 2:17:04 pm (UTC)'!
test35NilEqualsToObjectCastToNil

	self
		withMessageName: #typeCastNilEqualsObject
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 subclasses. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: UndefinedObject ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to nil type context' stamp: 'HAW 30/Dec/2026, 2:17:37 pm (UTC)'!
test36ObjectDistinctToNilCastOnFalseRejectsOnTrue

	self
		withMessageName: #typeCastDistinctNil
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 subclasses. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: UndefinedObject ].
	self
		withMessageName: #typeCastDistinctNil
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: Array.
			self assert: types includes: OrderedCollection ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to nil type context' stamp: 'HAW 30/Dec/2026, 2:17:37 pm (UTC)'!
test37IsNilMessageIfFalseRejectsNil

	self
		withMessageName: #isNilMessageReject
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: Array ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to nil type context' stamp: 'HAW 30/Dec/2026, 2:17:37 pm (UTC)'!
test38NotNilMessageIfTrueRejectsNil

	self
		withMessageName: #notNilMessageCast
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: Array ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to nil type context' stamp: 'HAW 30/Dec/2026, 2:18:49 pm (UTC)'!
test39NotNilMessageIfFalseCastToNil

	self
		withMessageName: #notNilMessageReject
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 := Array new. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: UndefinedObject ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to nil type context' stamp: 'HAW 30/Dec/2026, 2:18:49 pm (UTC)'!
test40IfNilMessageCastToNil

	self
		withMessageName: #ifNilMessageCast
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 := Array new. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: UndefinedObject ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to nil type context' stamp: 'HAW 30/Dec/2026, 3:53:26 pm (UTC)'!
test41_1IfNotNilRejectsNilFromItsBlockArgument

	self
		withMessageName: #ifNotNilMessageWithBlockArgument
		calculateTypesOfNode: 'v2'
		withinBlockWithCode: '[ :v2 |
	v1 isEmpty.
	v2 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: Array ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to nil type context' stamp: 'HAW 30/Dec/2026, 3:53:26 pm (UTC)'!
test41_2IfNotNilWithBlockArgumentRejectsNilFromTheVariableToo

	self
		withMessageName: #ifNotNilMessageWithBlockArgument
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ :v2 |
	v1 isEmpty.
	v2 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: Array ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to nil type context' stamp: 'HAW 30/Dec/2026, 6:18:11 pm (UTC)'!
test41_3IfNotNilInACascadeRejectsNil

	self
		withMessageName: #ifNotNilMessageInCascade
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 + 1. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'equals to nil type context' stamp: 'HAW 30/Dec/2026, 3:55:19 pm (UTC)'!
test41IfNotNilKeepsPreviousTypes

	self
		withMessageName: #ifNotNilMessageRejects
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: Array ]! !

!TypesWithContextAppliersTest methodsFor: 'disjunction / conjunction context' stamp: 'HAW 30/Dec/2026, 3:55:19 pm (UTC)'!
test42DisjunctionOnDifferentTypesCollectsThemAndRejectsRemaining

	self
		withMessageName: #disjunctionCastDifferentTypes
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: OrderedCollection.
			self assert: types includes: String ]! !

!TypesWithContextAppliersTest methodsFor: 'disjunction / conjunction context' stamp: 'HAW 30/Dec/2026, 3:57:26 pm (UTC)'!
test44NegatedDisjunctionRejectsCastedTypes

	self
		withMessageName: #disjunctionNegated
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'disjunction / conjunction context' stamp: 'HAW 30/Dec/2026, 3:58:30 pm (UTC)'!
test45ConjunctionOnDifferentTypesCollectsThemAndRejectsRemaining

	self
		withMessageName: #conjunctionCastDifferentTypes
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: String ]! !

!TypesWithContextAppliersTest methodsFor: 'disjunction / conjunction context' stamp: 'HAW 30/Dec/2026, 3:59:34 pm (UTC)'!
test46NegatedConjunctionAllowsAllPreviousTypes

	self
		withMessageName: #conjunctionNegated
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 3.
			self assert: types includes: Array.
			self assert: types includes: String.
			self assert: types includes: OrderedCollection ]! !

!TypesWithContextAppliersTest methodsFor: 'disjunction / conjunction context' stamp: 'HAW 30/Dec/2026, 3:59:34 pm (UTC)'!
test47ManyDisjunctionCollectsEachOneAndRejectsRemaining

	self
		withMessageName: #manyDisjunctionCastDifferentTypes
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 4.
			self assert: types includes: OrderedCollection.
			self assert: types includes: String.
			self assert: types includes: Array.
			self assert: types includes: Set ]! !

!TypesWithContextAppliersTest methodsFor: 'disjunction / conjunction context' stamp: 'HAW 30/Dec/2026, 3:59:34 pm (UTC)'!
test48ManyConjunctionCollectsCommonTypesAndRejectsRemaining

	self
		withMessageName: #manyConjunctionCastDifferentTypes
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 3.
			self assert: types includes: OrderedCollection.
			self assert: types includes: Array.
			self assert: types includes: Set ]! !

!TypesWithContextAppliersTest methodsFor: 'disjunction / conjunction context' stamp: 'HAW 30/Dec/2026, 5:09:23 pm (UTC)'!
test49_1ConjunctionTakesTheLastStatementOfItsBlockAsTheCondition

	self
		withMessageName: #conjunctionWithManyStatementsInItsBlock
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'disjunction / conjunction context' stamp: 'HAW 30/Dec/2026, 5:09:23 pm (UTC)'!
test49_2ConjunctionWithItsBlockInAVariableIgnoresThatCondition

	self
		withMessageName: #conjunctionWithItsBlockInAVariable
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: String.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'disjunction / conjunction context' stamp: 'HAW 30/Dec/2026, 3:59:34 pm (UTC)'!
test49ConjunctionOnlyOnOneSideAffectingContextIgnoresTheOtherSide

	self
		withMessageName: #conjunctionOnlyOnOneSideContext
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 factorial. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:54:19 pm (UTC)'!
test50IfNilWithoutReturnKeepsPreviousTypesInNextStatements

	self
		withMessageName: #ifNilMessageWithoutReturn
		calculateTypesOfNode: 'v1'
		atStatementWithCode: 'v1 + 1'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: SmallInteger.
			self assert: types includes: UndefinedObject ]! !

!TypesWithContextAppliersTest methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:55:34 pm (UTC)'!
test51IfNilWithReturnRejectsNilInNextStatements

	self
		withMessageName: #ifNilMessageWithReturn
		calculateTypesOfNode: 'v1'
		atStatementWithCode: 'v1 + 1'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:56:21 pm (UTC)'!
test52IsTypeMessageWithReturnOnIfTrueRejectsTypeInNextStatements

	self
		withMessageName: #isIsMessageWithReturnOnIfTrue
		calculateTypesOfNode: 'v1'
		atStatementWithCode: 'v1 + 1'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
test53IsTypeMessageWithReturnOnIfFalseCastsTypeInNextStatements

	self
		withMessageName: #isIsMessageWithReturnOnIfFalse
		calculateTypesOfNode: 'v1'
		atStatementWithCode: 'v1 + 1'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
test54TypeCastWithReturnOnIfTrueRejectsTypeInNextStatements

	self
		withMessageName: #typeCastWithReturnOnIfTrue
		calculateTypesOfNode: 'v1'
		atStatementWithCode: 'v1 first'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: String ]! !

!TypesWithContextAppliersTest methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
test55TypeCastWithReturnOnIfFalseCastsTypeInNextStatements

	self
		withMessageName: #typeCastWithReturnOnIfFalse
		calculateTypesOfNode: 'v1'
		atStatementWithCode: 'v1 + 1'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
test56StatementsBeforeAnIfNilWithReturnKeepPreviousTypes

	self
		withMessageName: #ifNilMessageWithReturnAfterAStatement
		calculateTypesOfNode: 'v1'
		atStatementWithCode: 'v1 printString'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: SmallInteger.
			self assert: types includes: UndefinedObject ]! !

!TypesWithContextAppliersTest methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
test57ReturnInOneBranchOfIfTrueIfFalseAppliesTheOtherBranchToNextStatements

	self
		withMessageName: #isIsMessageWithReturnInOneBranch
		calculateTypesOfNode: 'v1'
		atStatementWithCode: 'v1 + 1'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
test58IfNilWithReturnInsideALoopKeepsPreviousTypesAfterTheLoop

	self
		withMessageName: #ifNilMessageWithReturnInsideALoop
		calculateTypesOfNode: 'v1'
		atStatementWithCode: 'v1 + 1'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: SmallInteger.
			self assert: types includes: UndefinedObject ]! !

!TypesWithContextAppliersTest methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
test59DisjunctionWithReturnRejectsAllItsConditionsInNextStatements

	self
		withMessageName: #disjunctionWithReturn
		calculateTypesOfNode: 'v1'
		atStatementWithCode: 'v1 + v2 size'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ].
	self
		withMessageName: #disjunctionWithReturn
		calculateTypesOfNode: 'v2'
		atStatementWithCode: 'v1 + v2 size'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: String ]! !

!TypesWithContextAppliersTest methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 5:57:24 pm (UTC)'!
test60IfNilWithItsBlockInAVariableKeepsPreviousTypesInNextStatements

	self
		withMessageName: #ifNilMessageWithItsBlockInAVariable
		calculateTypesOfNode: 'v1'
		atStatementWithCode: 'v1 + 1'
		asserting: [ :types |
			self assert: types size equals: 2.
			self assert: types includes: SmallInteger.
			self assert: types includes: UndefinedObject ]! !

!TypesWithContextAppliersTest methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 6:46:47 pm (UTC)'!
test72AssignedIfNilWithReturnRejectsNilInNextStatements

	self
		withMessageName: #assignmentOfIfNilMessageWithReturn
		calculateTypesOfNode: 'v1'
		atStatementWithCode: 'v1 + v2'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 6:46:48 pm (UTC)'!
test73IfNilWithReturnInACascadeRejectsNilInNextStatements

	self
		withMessageName: #ifNilMessageWithReturnInCascade
		calculateTypesOfNode: 'v1'
		atStatementWithCode: 'v1 + 1'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'guard clause context' stamp: 'HAW 30/Dec/2026, 6:46:48 pm (UTC)'!
test74IfNotNilWithReturnInACascadeCastsToNilInNextStatements

	self
		withMessageName: #ifNotNilMessageWithReturnInCascade
		calculateTypesOfNode: 'v1'
		atStatementWithCode: 'v1 isNil'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: UndefinedObject ]! !

!TypesWithContextAppliersTest methodsFor: 'blocks of disjunction / conjunction context' stamp: 'HAW 30/Dec/2026, 6:12:34 pm (UTC)'!
test61BlockOfConjunctionIsInTheContextOfTheConditionBeforeIt

	self
		withMessageName: #conjunctionWithNotNil
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 odd. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'blocks of disjunction / conjunction context' stamp: 'HAW 30/Dec/2026, 6:12:34 pm (UTC)'!
test62BlockOfDisjunctionIsInTheContextOfTheConditionBeforeItRejected

	self
		withMessageName: #disjunctionWithIsNil
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 odd. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'blocks of disjunction / conjunction context' stamp: 'HAW 30/Dec/2026, 6:12:34 pm (UTC)'!
test63BlockOfConjunctionIsInTheContextOfAnIsTypeMessageBeforeIt

	self
		withMessageName: #conjunctionWithIsTypeMessage
		calculateTypesOfNode: 'v1'
		withinBlockWithCode: '[ v1 isEmpty. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: String ]! !

!TypesWithContextAppliersTest methodsFor: 'blocks of disjunction / conjunction context' stamp: 'HAW 30/Dec/2026, 6:12:34 pm (UTC)'!
test64LastBlockOfManyConjunctionIsInTheContextOfAllTheConditionsBeforeIt

	#('v1' 'v2') do: [ :aVariableName |
		self
			withMessageName: #manyConjunctionWithNotNil
			calculateTypesOfNode: aVariableName
			withinBlockWithCode: '[ v1 + v2 > 2. ]'
			asserting: [ :types |
				self assert: types size equals: 1.
				self assert: types includes: SmallInteger ] ]! !

!TypesWithContextAppliersTest methodsFor: 'blocks of disjunction / conjunction context' stamp: 'HAW 30/Dec/2026, 6:12:34 pm (UTC)'!
test65LastBlockOfManyDisjunctionIsInTheContextOfAllTheConditionsBeforeItRejected

	#('v1' 'v2') do: [ :aVariableName |
		self
			withMessageName: #manyDisjunctionWithIsNil
			calculateTypesOfNode: aVariableName
			withinBlockWithCode: '[ v1 + v2 > 2. ]'
			asserting: [ :types |
				self assert: types size equals: 1.
				self assert: types includes: SmallInteger ] ]! !

!TypesWithContextAppliersTest methodsFor: 'blocks of disjunction / conjunction context' stamp: 'HAW 30/Dec/2026, 6:12:34 pm (UTC)'!
test66ConjunctionThatIsTheConditionOfAnIfCastsInItsBlockAndInTheOneOfTheIf

	#('[ v1 odd. ]' '[ v1 + 1. ]') do: [ :aBlockSourceCode |
		self
			withMessageName: #conjunctionWithNotNilAsCondition
			calculateTypesOfNode: 'v1'
			withinBlockWithCode: aBlockSourceCode
			asserting: [ :types |
				self assert: types size equals: 1.
				self assert: types includes: SmallInteger ] ]! !

!TypesWithContextAppliersTest methodsFor: 'message sends context' stamp: 'HAW 30/Dec/2026, 6:16:08 pm (UTC)'!
test67MessageSendIsTypedWithTheTypeItsReceiverHasInTheContext

	self
		withMessageName: #messageSendToCastedVariable
		calculateTypesOfNode: '{v1 yourself}'
		withinBlockWithCode: '[ v1 yourself. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'message sends context' stamp: 'HAW 30/Dec/2026, 6:17:12 pm (UTC)'!
test68MessageSendToACastedVariableHasNoIncompleteTypeInfoDueToTheRejectedTypes

	self
		withMessageName: #messageSendNotUnderstoodByARejectedType
		calculateTypesOfNode: '{v1 odd}'
		withinNodeWithCode: '[ v1 odd. ]'
		assertingTypesAndIncompleteTypeInfo: [ :types :incompleteTypeInfoReasons |
			self assert: incompleteTypeInfoReasons isEmpty ]! !

!TypesWithContextAppliersTest methodsFor: 'message sends context' stamp: 'HAW 30/Dec/2026, 6:17:12 pm (UTC)'!
test69MessageSendChainIsTypedWithTheTypeItsFirstReceiverHasInTheContext

	self
		withMessageName: #messageSendChainToCastedVariable
		calculateTypesOfNode: '{v1 yourself yourself}'
		withinBlockWithCode: '[ v1 yourself yourself. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'message sends context' stamp: 'HAW 30/Dec/2026, 6:18:11 pm (UTC)'!
test70CascadeIsTypedWithTheTypeItsReceiverHasInTheContext

	self
		withMessageName: #cascadeToCastedVariable
		calculateTypesOfNode: '{v1
	printString;
	yourself}'
		withinBlockWithCode: '[
	v1
		printString;
		yourself. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'message sends context' stamp: 'HAW 30/Dec/2026, 6:18:11 pm (UTC)'!
test71AssignmentIsTypedWithTheTypeItsValueHasInTheContext

	self
		withMessageName: #assignmentOfMessageSendToCastedVariable
		calculateTypesOfNode: '{v2 := v1 yourself}'
		withinBlockWithCode: '[ v2 := v1 yourself. ]'
		asserting: [ :types |
			self assert: types size equals: 1.
			self assert: types includes: SmallInteger ]! !

!TypesWithContextAppliersTest methodsFor: 'live type' stamp: 'HAW 30/Dec/2026, 6:48:26 pm (UTC)'!
test75LiveTypeOfAVariableAtAStatementIsTheOneTheContextLeavesIt

	self
		assert: (self withMessageName: #ifNilMessageWithReturn liveTypeOfNode: 'v1' withinNodeWithCode: 'v1 + 1')
		equals: (LiveType for: { SmallInteger })! !

!TypesWithContextAppliersTest methodsFor: 'live type' stamp: 'HAW 30/Dec/2026, 6:48:27 pm (UTC)'!
test76LiveTypeOfAVariableAtAStatementKeepsNilWhenNoContextRejectsIt

	self
		assert: (self withMessageName: #ifNilMessageWithoutReturn liveTypeOfNode: 'v1' withinNodeWithCode: 'v1 + 1')
		equals: (LiveType for: { SmallInteger. UndefinedObject })! !

!TypesWithContextAppliersTest methodsFor: 'live type' stamp: 'HAW 30/Dec/2026, 6:48:27 pm (UTC)'!
test77LiveTypeOfAVariableInsideABlockIsTheOneTheContextLeavesIt

	self
		assert: (self withMessageName: #ifNilMessageCast liveTypeOfNode: 'v1' withinNodeWithCode: '[ v1 := Array new. ]')
		equals: (LiveType for: { UndefinedObject })! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 19/Feb/2019, 5:50:51 pm (UTC)'!
test01WhenIsImplementedOnlyInRootReturnsThatImplementorOnly

	| implementors  |

	implementors := Smalltalk actualImplementorsOf: #implementedOnRootOnly: in: TypeInfoRootTestClass.

	self assert: implementors size equals: 1.
	self assert: (implementors includes: (MethodReference method: TypeInfoRootTestClass >> #implementedOnRootOnly:))! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 19/Feb/2019, 5:50:51 pm (UTC)'!
test02ReturnsImplementorsOfSuperclasses

	| implementors  |

	implementors := Smalltalk actualImplementorsOf: #implementedOnRootOnly: in: TypeInfoSibling1TestClass.

	self assert: implementors size equals: 1.
	self assert: (implementors includes: (MethodReference method: TypeInfoRootTestClass >> #implementedOnRootOnly:))! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 21/Aug/2019, 3:59:08 pm (UTC)'!
test03IfNotImplementedInRootOrSuperclassesDoesNotIncludeSubclassesImplementations

	| implementors  |

	implementors := Smalltalk actualImplementorsOf: #implementedOnRootOnly: in: Object.

	self assert: 2 equals: implementors size.
	self assert: (implementors includes: (NotImplementedMethod class: Object selector: #implementedOnRootOnly:)).
	self assert: (implementors includes: (MethodReference class: TypeInfoRootTestClass selector: #implementedOnRootOnly:)).
! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 19/Feb/2019, 5:50:38 pm (UTC)'!
test04IncludesSubclassesImplementations

	| implementors  |

	implementors := Smalltalk actualImplementorsOf: #implementedOnRootAndSibling1: in: TypeInfoRootTestClass.

	self assert: implementors size equals: 2.
	self assert: (implementors includes: (MethodReference class: TypeInfoRootTestClass selector: #implementedOnRootAndSibling1:)).
	self assert: (implementors includes: (MethodReference class: TypeInfoSibling1TestClass selector: #implementedOnRootAndSibling1:)).! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 21/Aug/2019, 4:00:53 pm (UTC)'!
test05DoesNotIncludeImplementorsOfSubclassesNotDefinedInSuperclass

	| implementors  |

	implementors := Smalltalk actualImplementorsOf: #implementedOnSibling1AndSibling2: in: TypeInfoRootTestClass.

	self assert: implementors size equals: 3.
	self assert: (implementors includes: (NotImplementedMethod class: TypeInfoRootTestClass selector: #implementedOnSibling1AndSibling2:)).
	self assert: (implementors includes: (MethodReference class: TypeInfoSibling1TestClass selector: #implementedOnSibling1AndSibling2:)).
	self assert: (implementors includes: (MethodReference class: TypeInfoSibling2TestClass selector: #implementedOnSibling1AndSibling2:))! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 19/Feb/2019, 5:51:11 pm (UTC)'!
test06DoesNotIncludeImplementorsOfSiblingsWhenNotDefinedInSuperclass

	| implementors  |

	implementors := Smalltalk actualImplementorsOf: #implementedOnSibling1AndSibling2: in: TypeInfoSibling1TestClass.

	self assert: implementors size equals: 1.
	self assert: (implementors includes: (MethodReference class: TypeInfoSibling1TestClass selector: #implementedOnSibling1AndSibling2:))! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 19/Feb/2019, 5:50:16 pm (UTC)'!
test07ReturnsAllSubclassesImplementorsOfTheHighestImplementorClass

	| implementors  |

	implementors := Smalltalk actualImplementorsOf: #implementedOnAll: in: TypeInfoSibling1TestClass.

	self assert: implementors size equals: 3.
	self assert: (implementors includes: (MethodReference class: TypeInfoRootTestClass selector: #implementedOnAll:)).
	self assert: (implementors includes: (MethodReference class: TypeInfoSibling1TestClass selector: #implementedOnAll:)).
	self assert: (implementors includes: (MethodReference class: TypeInfoSibling2TestClass selector: #implementedOnAll:))! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 4/Apr/2019, 12:23:04 pm (UTC)'!
test08highestClassImplementingSelectorReturnsHighgestClass

	self assert: (OrderedCollection highestClassImplementing: #at:put: ifNone: [ self fail ]) equals: Object! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 4/Apr/2019, 12:23:59 pm (UTC)'!
test09WhenNoHighestClassImplementingSelectorIfNoneBlockIsEvaluated

	self assert: (OrderedCollection highestClassImplementing: #none ifNone: [ true ])! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 7:01:24 pm (UTC)'!
test10ActualImplementorsOfAMessageSentToAClassAreTheOnesOfItsHierarchy

	| finder |

	finder := Smalltalk
		allActualImplementorsOf: #implementedOnAll:
		sentTo: (LiveType for: { TypeInfoSibling1TestClass }).

	self
		assertImplementorsOf: finder
		are: {
			MethodReference class: TypeInfoRootTestClass selector: #implementedOnAll:.
			MethodReference class: TypeInfoSibling1TestClass selector: #implementedOnAll:.
			MethodReference class: TypeInfoSibling2TestClass selector: #implementedOnAll: }! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 7:01:46 pm (UTC)'!
test11ActualImplementorsOfAMessageSentToRelatedClassesAreTheOnesOfTheirCommonSuperclass

	| finder |

	finder := Smalltalk
		allActualImplementorsOf: #implementedOnSibling1AndSibling2:
		sentTo: (LiveType for: { TypeInfoSibling1TestClass. TypeInfoSibling2TestClass }).

	self
		assertImplementorsOf: finder
		are: {
			NotImplementedMethod class: TypeInfoRootTestClass selector: #implementedOnSibling1AndSibling2:.
			MethodReference class: TypeInfoSibling1TestClass selector: #implementedOnSibling1AndSibling2:.
			MethodReference class: TypeInfoSibling2TestClass selector: #implementedOnSibling1AndSibling2: }! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 7:02:15 pm (UTC)'!
test12ActualImplementorsOfAMessageSentToUnrelatedClassesAreTheOnesOfEachClass

	| finder |

	finder := Smalltalk
		allActualImplementorsOf: #implementedOnRootAndActualImplementorsTest
		sentTo: (LiveType for: { TypeInfoSibling1TestClass. self class }).

	self
		assertImplementorsOf: finder
		are: {
			MethodReference class: TypeInfoRootTestClass selector: #implementedOnRootAndActualImplementorsTest.
			MethodReference class: self class selector: #implementedOnRootAndActualImplementorsTest }! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 7:02:25 pm (UTC)'!
test13AClassThatDoesNotImplementTheMessageIsAmongTheActualImplementorsAsNotImplemented

	| finder |

	finder := Smalltalk
		allActualImplementorsOf: #implementedOnRootOnly:
		sentTo: (LiveType for: { TypeInfoRootTestClass. self class }).

	self
		assertImplementorsOf: finder
		are: {
			MethodReference class: TypeInfoRootTestClass selector: #implementedOnRootOnly:.
			NotImplementedMethod class: self class selector: #implementedOnRootOnly: }! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 7:02:39 pm (UTC)'!
test14NilIsOneMoreClassOfTheActualImplementorsWhenItUnderstandsTheMessage

	| finder |

	finder := Smalltalk
		allActualImplementorsOf: #addType:ifFull:
		sentTo: (LiveType for: { Array. UndefinedObject }).

	self
		assertImplementorsOf: finder
		are: {
			MethodReference class: Array selector: #addType:ifFull:.
			MethodReference class: UndefinedObject selector: #addType:ifFull: }! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 7:02:49 pm (UTC)'!
test15NilIsLeftOutOfTheActualImplementorsWhenItDoesNotUnderstandTheMessage

	| finder |

	finder := Smalltalk
		allActualImplementorsOf: #implementedOnRootOnly:
		sentTo: (LiveType for: { TypeInfoRootTestClass. UndefinedObject }).

	self
		assertImplementorsOf: finder
		are: { MethodReference class: TypeInfoRootTestClass selector: #implementedOnRootOnly: }! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 7:03:12 pm (UTC)'!
test16NilIsLeftOutOfTheActualImplementorsOfUnrelatedClassesWhenItDoesNotUnderstandTheMessage

	| finder |

	finder := Smalltalk
		allActualImplementorsOf: #implementedOnRootOnly:
		sentTo: (LiveType for: { TypeInfoRootTestClass. self class. UndefinedObject }).

	self
		assertImplementorsOf: finder
		are: {
			MethodReference class: TypeInfoRootTestClass selector: #implementedOnRootOnly:.
			NotImplementedMethod class: self class selector: #implementedOnRootOnly: }! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 7:03:24 pm (UTC)'!
test17NilIsNotLeftOutOfTheActualImplementorsWhenItIsTheOnlyType

	| finder |

	finder := Smalltalk
		allActualImplementorsOf: #implementedOnRootOnly:
		sentTo: (LiveType for: { UndefinedObject }).

	self
		assertImplementorsOf: finder
		are: { NotImplementedMethod class: UndefinedObject selector: #implementedOnRootOnly: }! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 7:03:55 pm (UTC)'!
test18ActualLocalImplementorsOfAMessageSentToRelatedClassesAreTheOnesEachClassRuns

	| finder |

	finder := Smalltalk
		allActualLocalImplementorsOf: #implementedOnAll:
		sentTo: (LiveType for: { TypeInfoSibling1TestClass. TypeInfoSibling2TestClass }).

	self
		assertImplementorsOf: finder
		are: {
			MethodReference class: TypeInfoSibling1TestClass selector: #implementedOnAll:.
			MethodReference class: TypeInfoSibling2TestClass selector: #implementedOnAll: }! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 7:04:16 pm (UTC)'!
test19NilIsNotImplementedAmongTheActualLocalImplementorsWhenItDoesNotUnderstandTheMessage

	| finder |

	finder := Smalltalk
		allActualLocalImplementorsOf: #implementedOnRootOnly:
		sentTo: (LiveType for: { TypeInfoRootTestClass. UndefinedObject }).

	self
		assertImplementorsOf: finder
		are: { MethodReference class: TypeInfoRootTestClass selector: #implementedOnRootOnly: }.
	self
		assert: finder notImplemented asArray
		equals: { NotImplementedMethod class: UndefinedObject selector: #implementedOnRootOnly: }! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 11:28:25 pm (UTC)'!
test20TheLabelOfTheActualImplementorsShowsTheLiveTypeTheMessageIsSentTo

	| finder |

	finder := Smalltalk
		allActualImplementorsOf: #addType:ifFull:
		sentTo: (LiveType for: { Array. UndefinedObject }).

	self assert: finder label equals: 'Actual Implementors of addType:ifFull: in <Array|nil>'! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 11:29:25 pm (UTC)'!
test21TheLabelOfTheActualLocalImplementorsShowsTheLiveTypeTheMessageIsSentTo

	| finder |

	finder := Smalltalk
		allActualLocalImplementorsOf: #implementedOnAll:
		sentTo: (LiveType for: { TypeInfoSibling1TestClass. TypeInfoSibling2TestClass }).

	self
		assert: finder label
		equals: 'Actual Local Implementors of implementedOnAll: in <TypeInfoRootTestClass # TypeInfoSibling1TestClass | TypeInfoSibling2TestClass>'! !

!ActualImplementorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 11:29:34 pm (UTC)'!
test22TheLabelOfTheActualImplementorsListsAtMostFiveClasses

	| finder |

	finder := Smalltalk
		allActualImplementorsOf: #implementedOnRootOnly:
		sentTo: (LiveType for: { SmallInteger. String. Character. True. SmallFloat64. Date }).

	self
		assert: finder label
		equals: 'Actual Implementors of implementedOnRootOnly: in <any # SmallInteger | String | Character | True | SmallFloat64 | ...>'! !

!ActualImplementorsTest methodsFor: 'assertions' stamp: 'HAW 21/Dec/2026, 7:01:24 pm (UTC)'!
assertImplementorsOf: anImplementorsFinder are: expectedImplementors

	self assert: anImplementorsFinder implementorsSorted asSet equals: expectedImplementors asSet! !

!ActualImplementorsTest methodsFor: 'test data' stamp: 'HAW 21/Dec/2026, 7:02:15 pm (UTC)'!
implementedOnRootAndActualImplementorsTest! !

!ActualScopeRefactoringTest methodsFor: 'test objects' stamp: 'HAW 22/Dec/2026, 3:34:16 pm (UTC)'!
implementorsToRefactorOf: aSelector sentTo: aCollectionOfClasses

	| implementors |

	implementors := Set new.
	RenameSelectorWithActualScope
		addActualImplementorsOf: aSelector
		sentTo: (LiveType for: aCollectionOfClasses)
		to: implementors
		andActualSendersTo: OrderedCollection new
		inSystem: Smalltalk.

	^implementors! !

!ActualScopeRefactoringTest methodsFor: 'test objects' stamp: 'HAW 22/Dec/2026, 3:36:09 pm (UTC)'!
parameterOfSendToHasHeld: aCollectionOfClasses

	| typeInfo |

	typeInfo := (self class >> #sendTo:) typeInfoOfVariableNamed: 'anObject'.
	typeInfo removeAllTypes.
	aCollectionOfClasses do: [ :aClass | typeInfo addType: aClass ]! !

!ActualScopeRefactoringTest methodsFor: 'test objects' stamp: 'HAW 22/Dec/2026, 3:36:09 pm (UTC)'!
renameApplierOnTheSendOfSendTo

	| applier |

	applier := RenameSelectorWithActualScopeApplier
		on: nil
		of: (self class >> #sendTo:) methodNode block statements last expr
		in: self class
		at: #sendTo:.
	applier initializeImplementorsAndSenders.

	^applier! !

!ActualScopeRefactoringTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 3:34:16 pm (UTC)'!
test01ImplementorsToRefactorForAMessageSentToAClassAreItsActualImplementors

	| implementors |

	implementors := self implementorsToRefactorOf: #implementedOnRootOnly: sentTo: { TypeInfoSibling1TestClass }.

	self assert: implementors equals: (Set with: TypeInfoRootTestClass >> #implementedOnRootOnly:)! !

!ActualScopeRefactoringTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 3:34:41 pm (UTC)'!
test02ImplementorsToRefactorForAMessageSentToRelatedClassesAreTheOnesOfEachClass

	| implementors |

	implementors := self
		implementorsToRefactorOf: #implementedOnSibling1AndSibling2:
		sentTo: { TypeInfoSibling1TestClass. TypeInfoSibling2TestClass }.

	self
		assert: implementors
		equals: (Set
			with: TypeInfoSibling1TestClass >> #implementedOnSibling1AndSibling2:
			with: TypeInfoSibling2TestClass >> #implementedOnSibling1AndSibling2:)! !

!ActualScopeRefactoringTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 3:34:51 pm (UTC)'!
test03ImplementorsToRefactorForAMessageSentToAClassAndNilAreAlsoTheOnesOfNilWhenItUnderstandsIt

	| implementors |

	implementors := self implementorsToRefactorOf: #addType:ifFull: sentTo: { Array. UndefinedObject }.

	self
		assert: implementors
		equals: (Set with: Array >> #addType:ifFull: with: UndefinedObject >> #addType:ifFull:)! !

!ActualScopeRefactoringTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 3:35:02 pm (UTC)'!
test04NilIsLeftOutOfTheImplementorsToRefactorWhenItDoesNotUnderstandTheMessage

	| implementors |

	implementors := self implementorsToRefactorOf: #implementedOnRootOnly: sentTo: { TypeInfoRootTestClass. UndefinedObject }.

	self assert: implementors equals: (Set with: TypeInfoRootTestClass >> #implementedOnRootOnly:)! !

!ActualScopeRefactoringTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 3:35:29 pm (UTC)'!
test05NilIsNotLeftOutOfTheImplementorsToRefactorWhenItIsTheOnlyType

	| implementors |

	implementors := self implementorsToRefactorOf: #implementedOnRootOnly: sentTo: { UndefinedObject }.

	self
		assert: implementors
		equals: (Set with: (NotImplementedMethod class: UndefinedObject selector: #implementedOnRootOnly:))! !

!ActualScopeRefactoringTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 3:35:40 pm (UTC)'!
test06SendersToRefactorForAMessageSentToAClassAreTheActualSendersOfItsImplementors

	| senders |

	senders := OrderedCollection new.
	RenameSelectorWithActualScope
		addActualImplementorsOf: #implementedOnRootOnly:
		sentTo: (LiveType for: { TypeInfoRootTestClass })
		to: Set new
		andActualSendersTo: senders
		inSystem: Smalltalk.

	self assert: (senders includes: (ActualSendersTest >> #sendToSibling2AndRoot) asMethodReference)! !

!ActualScopeRefactoringTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 3:36:09 pm (UTC)'!
test07ARefactoringOnAMessageSendCollectsTheImplementorsForTheLiveTypeOfItsReceiver

	| applier |

	self parameterOfSendToHasHeld: { TypeInfoRootTestClass. UndefinedObject }.
	applier := self renameApplierOnTheSendOfSendTo.

	applier actualImplementorsAndSenders.

	self assert: applier implementors asSet equals: (Set with: TypeInfoRootTestClass >> #implementedOnRootOnly:)! !

!ActualScopeRefactoringTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 3:37:21 pm (UTC)'!
test08NilIsNotAReceiverTypeMissingAmongTheImplementorsWhenItDoesNotUnderstandTheMessage

	| receiverTypesConform |

	self parameterOfSendToHasHeld: { TypeInfoRootTestClass. UndefinedObject }.
	receiverTypesConform := ReceiverTypesOfMessageSendsConform
		from: { self class >> #sendTo: }
		to: { TypeInfoRootTestClass >> #implementedOnRootOnly: }.

	self assert: receiverTypesConform value isEmpty! !

!ActualScopeRefactoringTest methodsFor: 'test data' stamp: 'HAW 22/Dec/2026, 3:36:09 pm (UTC)'!
sendTo: anObject

	^anObject implementedOnRootOnly: 1! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 1:46:27 pm (UTC)'!
test01SurelyRecognizeTypeSenderWhenSentToInstanceVariable

	v1 := self.

	v1 m1.

	self assert: (self class>>thisContext selector doesOnlySurelySend: self class>>#m1)! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 1:48:27 pm (UTC)'!
test02SurelyRecognizeTypeSenderWhenSentToTemporaryVariable

	| t1 |

	t1 := self.

	t1 m1.

	self assert: (self class>>thisContext selector doesOnlySurelySend: self class>>#m1)! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 1:49:30 pm (UTC)'!
test03SurelyRecognizeTypeSenderInACollaboration

	1 + 2.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (1 class>>#+))! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 1:58:59 pm (UTC)'!
test04RecognizeTypeSendersToInstancesOfSubClasses

	1 factorial.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (1 class lookupSelector: #factorial))! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 2:14:06 pm (UTC)'!
test05RecognizeTypeSendersToLiteralTrue

	true & true.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (true class lookupSelector: #&))! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 1:59:37 pm (UTC)'!
test06RecognizeTypeSendersToLiteralFalse

	false & true.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (false class lookupSelector: #&))! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 2:14:36 pm (UTC)'!
test07RecognizeTypeSendersToThisContext

	thisContext selector.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (thisContext class lookupSelector: #selector))! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 2:14:58 pm (UTC)'!
test08RecognizeTypeSendersToSelf

	self m1.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (self class lookupSelector: #m1))! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 21/Oct/2018, 4:16:33 am (UTC)'!
test09_01

	"
	VariableNode>>typesIn: should return
	1) Array with: aCompiledMethod methodClass superclass
	or
	2) Array with: aCompiledMethod methodClass

	when receiver is super?"! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 2:15:17 pm (UTC)'!
test09RecognizeTypeSendersToSuper

	super selector.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (self class lookupSelector: #selector))! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 2:17:13 pm (UTC)'!
test10RecognizeTypeSendersToSelfOfMessageImplementedInSuperclass

	self selector.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (self class lookupSelector: #selector))! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 2:18:17 pm (UTC)'!
test11RecognizeTypeSendersToReturnsOfMessageSend

	self m1 + 2.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (1 class lookupSelector: #+))! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 2:20:33 pm (UTC)'!
test12RecognizeTypeSendersOfChainedMessageSends

	self m2 m1 + 2.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (1 class lookupSelector: #+))! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 2:21:33 pm (UTC)'!
test13RecognizeTypeSendersToReturnOfMessageSendNoMatterThePrecedence

	"
	self class initializeMethodsTypeInformation.
	"

	(self m3: 1) + 2.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (1 class lookupSelector: #+))! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 19/Feb/2019, 3:07:31 pm (UTC)'!
test14RecognizeTypeSendersToClasses

	ActualSendersTest m1.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (self class class lookupSelector: #m1))! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 19/Feb/2019, 3:07:31 pm (UTC)'!
test15RecognizeTypeSendersToVariablesReferencingClasses

	| t1 |

	t1 := ActualSendersTest.
	t1 m1.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (self class class lookupSelector: #m1))! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 30/Jan/2024, 7:51:11 pm (UTC)'!
test16RecognizeTypeSendersToAnyLiteral

	"
	self class initializeMethodsTypeInformation.
	"
	$a asString.

	self assert: (self class>>thisContext selector doesOnlySurelySend: ($a class lookupSelector: #asString))! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 14/Mar/2019, 12:55:02 pm (UTC)'!
test17CanRecognizePossibleTypeSenders

	| t1 sendersCollector sureSender possibleSender |

	true & false.
	"This code never executes but it is here to get possible senders.
	Because it never executes there is no type info of t1 - Hernan"
	true ifFalse: [
		"This assigment is to avoid compilation warning - Hernan"
		t1 := 1.
		t1 & true ].

	sendersCollector := self class>>thisContext selector actualSendersOf: (true class lookupSelector: #&).

	self assert: sendersCollector hasSureMessageSends.
	self assert: sendersCollector sureMessageSends size equals: 1.
	sureSender := sendersCollector sureMessageSends anyOne.

	self assert: sureSender isMessageNode.
	self assert: sureSender receiver isTruePseudoVariable.
	self assert: sureSender arguments anyOne isFalsePseudoVariable.

	self assert: sendersCollector hasPossibleMessageSends.
	self assert: sendersCollector possibleMessageSends size equals: 1.
	possibleSender := sendersCollector possibleMessageSends anyOne key.

	self assert: possibleSender isMessageNode.
	self assert: possibleSender receiver key equals: 't1'.
	self assert: possibleSender arguments anyOne isTruePseudoVariable.
	! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 2:27:34 pm (UTC)'!
test18RecognizeTypeSendersWhenReturnTypeIsSelfType

	1 yourself + 2.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (1 class lookupSelector: #+)).
! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 2:29:11 pm (UTC)'!
test19RecognizeTypeSendersWhenReturnTypeIsClassType

	self class m1.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (self class class lookupSelector: #m1)).
	self deny: (self class>>thisContext selector doesOnlySurelySend: (self class lookupSelector: #m1)).
! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 14/Mar/2019, 7:44:25 pm (UTC)'!
test20SurelySendWhenReceiverTypeIsSuperclassOfImplementorType

	self assert: (self class superclass>>#runCase doesOnlySurelySend: self class>>#setUp).
	! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 10/Aug/2019, 4:08:14 pm (UTC)'!
test21ActualSendersWorksWithCascadeMessageSends

	self
		m1;
		m2.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (self class>>#m1)).
	self assert: (self class>>thisContext selector doesOnlySurelySend: (self class>>#m2)).! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 22/Jun/2020, 10:43:56 pm (UTC)'!
test22ActualSendersDoesNotHangWhenReceiverIsTempVarInMethodWithoutTypes

	| tempSelf possibleSender sendersCollector |

	(self class>>thisContext selector) removeProperties.

	tempSelf := self.
	tempSelf m1.

	sendersCollector := (self class>>thisContext selector) actualSendersOf: (self class>>#m1).

	self deny: sendersCollector hasSureMessageSends.

	self assert: sendersCollector hasPossibleMessageSends.
	self assert: sendersCollector possibleMessageSends size equals: 1.
	possibleSender := sendersCollector possibleMessageSends anyOne key.

	self assert: possibleSender isMessageNode.
	self assert: 'tempSelf' equals: possibleSender receiver key.
	self assert: #m1 equals: possibleSender selector key


	! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 12:12:37 am (UTC)'!
test23ASendToAnInstanceOfAClassIsASureSendOfAMethodNotImplementedInThatClass

	TypeInfoSibling2TestClass new implementedOnRootOnly: 1.

	self assert: (self class>>thisContext selector doesOnlySurelySend: (NotImplementedMethod class: TypeInfoSibling2TestClass selector: #implementedOnRootOnly:))! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 12:12:47 am (UTC)'!
test24ASendToAnInstanceOfTheSuperclassIsNotASureSendOfAMethodNotImplementedInAClass

	| sendersCollector |

	TypeInfoRootTestClass new implementedOnRootOnly: 1.

	sendersCollector := self class>>thisContext selector actualSendersOf: (NotImplementedMethod class: TypeInfoSibling2TestClass selector: #implementedOnRootOnly:).

	self deny: sendersCollector hasSureMessageSends! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 12:13:06 am (UTC)'!
test25ActualSendersOfAMessageSentToRelatedClassesAreTheOnesOfTheMethodTheirCommonSuperclassRuns

	| collector |

	collector := MultiImplementorsActualMessageSendsCollector
		of: #implementedOnAll:
		sentTo: (LiveType for: { TypeInfoSibling1TestClass. TypeInfoSibling2TestClass }).

	self
		assert: collector sentImplementors asSet
		equals: (Set with: TypeInfoRootTestClass >> #implementedOnAll:)! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 12:13:28 am (UTC)'!
test26ActualSendersOfAMessageTheCommonSuperclassDoesNotUnderstandAreTheOnesOfTheMethodEachClassRuns

	| collector |

	collector := MultiImplementorsActualMessageSendsCollector
		of: #implementedOnSibling1AndSibling2:
		sentTo: (LiveType for: { TypeInfoSibling1TestClass. TypeInfoSibling2TestClass }).

	self
		assert: collector sentImplementors asSet
		equals: (Set
			with: TypeInfoSibling1TestClass >> #implementedOnSibling1AndSibling2:
			with: TypeInfoSibling2TestClass >> #implementedOnSibling1AndSibling2:)! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 12:13:46 am (UTC)'!
test27ActualSendersOfAMessageSentToAClassAndNilAreAlsoTheOnesOfTheMethodNilRunsWhenItUnderstandsIt

	| collector |

	collector := MultiImplementorsActualMessageSendsCollector
		of: #addType:ifFull:
		sentTo: (LiveType for: { Array. UndefinedObject }).

	self
		assert: collector sentImplementors asSet
		equals: (Set with: Array >> #addType:ifFull: with: UndefinedObject >> #addType:ifFull:)! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 12:13:56 am (UTC)'!
test28NilIsLeftOutOfTheActualSendersWhenItDoesNotUnderstandTheMessage

	| collector |

	collector := MultiImplementorsActualMessageSendsCollector
		of: #implementedOnRootOnly:
		sentTo: (LiveType for: { TypeInfoRootTestClass. UndefinedObject }).

	self
		assert: collector sentImplementors asSet
		equals: (Set with: TypeInfoRootTestClass >> #implementedOnRootOnly:)! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 12:14:16 am (UTC)'!
test29NilIsNotLeftOutOfTheActualSendersWhenItIsTheOnlyType

	| collector |

	collector := MultiImplementorsActualMessageSendsCollector
		of: #implementedOnRootOnly:
		sentTo: (LiveType for: { UndefinedObject }).

	self
		assert: collector sentImplementors asSet
		equals: (Set with: (NotImplementedMethod class: UndefinedObject selector: #implementedOnRootOnly:))! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 1:12:51 pm (UTC)'!
test30TheRangesOfTheSendsOfAMethodNotImplementedInAClassAreTheOnesOfTheSendsToThatClass

	| sender ranges |

	sender := self class >> #sendToSibling2AndRoot.

	ranges := sender asMethodReference rangesOfSendsOfAll: { NotImplementedMethod class: TypeInfoSibling2TestClass selector: #implementedOnRootOnly: }.

	self assert: ranges asArray equals: { self rangeOf: 'implementedOnRootOnly: 1' in: sender }! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 1:13:42 pm (UTC)'!
test31TheSendsHighlightedInAnActualSenderAreTheOnesOfTheMethodsThatWereSent

	| sender messageSet |

	sender := self class >> #sendToSibling2AndRoot.

	messageSet := ActualSendersMessageSet
		messageList: { sender asMethodReference }
		sentImplementors: { NotImplementedMethod class: TypeInfoSibling2TestClass selector: #implementedOnRootOnly: }.

	self
		assert: (messageSet messageSendsRangesOf: #implementedOnRootOnly:) asArray
		equals: { self rangeOf: 'implementedOnRootOnly: 1' in: sender }! !

!ActualSendersTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 2:19:17 pm (UTC)'!
test32ASendToAReceiverThatCanBeNilIsASureSendOfTheMethodNilRuns

	| receiver |

	receiver := nil.
	receiver := Array new.
	receiver isEmptyOrNil.

	self assert: (self class>>thisContext selector doesOnlySurelySend: UndefinedObject >> #isEmptyOrNil)! !

!ActualSendersTest methodsFor: 'test data' stamp: 'HAW 21/Oct/2018, 4:32:19 am (UTC)'!
m1

	"
	self initializeMethodsTypeInformation.
	self new m1.
	self returnTypesAt: #m1
	"

	^1+2! !

!ActualSendersTest methodsFor: 'test data' stamp: 'HAW 17/Jan/2019, 2:19:41 pm (UTC)'!
m2

	"
	self initializeMethodsTypeInformation.
	self new m2.
	self returnTypesAt: #m2
	"

	"This collaboraion is to avoid a quick self return - Hernan"
	1 + 1.

	^self! !

!ActualSendersTest methodsFor: 'test data' stamp: 'HAW 21/Oct/2018, 4:35:56 am (UTC)'!
m3: anObject

	"
	self initializeMethodsTypeInformation.
	self new m3: 1.
	self returnTypesAt: #m3:
	"

	^anObject + 2! !

!ActualSendersTest methodsFor: 'test data' stamp: 'HAW 22/Dec/2026, 1:12:51 pm (UTC)'!
rangeOf: aSourceCodeFragment in: aCompiledMethod

	| start |

	start := aCompiledMethod sourceCode asString findString: aSourceCodeFragment.

	^start to: start + aSourceCodeFragment size - 1! !

!ActualSendersTest methodsFor: 'test data' stamp: 'HAW 22/Dec/2026, 1:12:51 pm (UTC)'!
sendToSibling2AndRoot

	TypeInfoSibling2TestClass new implementedOnRootOnly: 1.
	TypeInfoRootTestClass new implementedOnRootOnly: 2! !

!ActualSendersTest methodsFor: 'test data' stamp: 'HAW 14/Mar/2019, 7:19:27 pm (UTC)'!
setUp

	"Do not remove. It is used in test20.... - Hernan"! !

!ActualSendersTest class methodsFor: 'test data' stamp: 'HAW 21/Oct/2018, 1:40:36 pm (UTC)'!
m1

	^1+1! !

!AdditionalMethodStateTest methodsFor: 'tests' stamp: 'HAW 27/Feb/2019, 9:02:46 pm (UTC)'!
test01topBlockTempsMapReturnsTheTempsMapOfTheMethod

	| thisMethodNode topContextTempsMap topContextTempsMapKey |

	thisMethodNode := thisContext methodNode.

	topContextTempsMap := thisMethodNode topBlockTempsMap.
	topContextTempsMapKey := thisMethodNode blockExtentsToTempsMap keys detect: [ :anInterval | anInterval first = 0 ].

	self assert: topContextTempsMap equals: (thisMethodNode blockExtentsToTempsMap at: topContextTempsMapKey)! !

!AdditionalMethodStateTest methodsFor: 'tests' stamp: 'HAW 28/Feb/2019, 8:42:21 pm (UTC)'!
test02MethodWithNoParametersNoTemporariesAreInitializedCorrectly

	| methodUnderTest methodState |

	methodUnderTest := self initializeTypeInfoFor: #m01_no_arguments_no_temporaries.
	self m01_no_arguments_no_temporaries.
	methodState := methodUnderTest properties.

	"This assertions are questionables becuase I'm testing implementation but
	I do it becuase I want to see if the AdditionalMethodState is initialzed correctly - Hernan"
	self assert: methodState variablesRawTypes isNil.
	self assert: methodState remoteVectorRawTypes isNil.

	self assert: (methodState rawTypesOf: 'var1' ifAbsent: [ 1 ]) equals: 1.
	! !

!AdditionalMethodStateTest methodsFor: 'tests' stamp: 'HAW 28/Feb/2019, 8:47:16 pm (UTC)'!
test03MethodWithOnlyOneArgumentAreInitializedCorrectly

	| methodUnderTest |

	methodUnderTest := self initializeTypeInfoFor: #m02_one_argument:.
	self m02_one_argument: 1.

	self assertRawTypesOf: 'arg1' in: methodUnderTest includesOnly: 1 class.! !

!AdditionalMethodStateTest methodsFor: 'tests' stamp: 'HAW 28/Feb/2019, 8:44:58 pm (UTC)'!
test04rawTypesOfInvalidVariableNameEvaluatesIfAbsentBlock

	| methodUnderTest |

	methodUnderTest := self initializeTypeInfoFor: #m02_one_argument:.
	self m02_one_argument: 1.

	self assert: (methodUnderTest properties rawTypesOf: 'x' ifAbsent: [ nil ]) isNil! !

!AdditionalMethodStateTest methodsFor: 'tests' stamp: 'HAW 28/Feb/2019, 8:47:41 pm (UTC)'!
test05MethodWithOnlyOneTempTwoArgumentsAreInitializedCorrectly

	| methodUnderTest |

	methodUnderTest := self initializeTypeInfoFor: #m03_one_temp_two_arguments:arg2:.
	self m03_one_temp_two_arguments: 'hello' arg2: 1.0.

	self assertRawTypesOf: 'arg1' in: methodUnderTest includesOnly: 'hello' class.
	self assertRawTypesOf: 'arg2' in: methodUnderTest includesOnly: 1.0 class.
	self assertRawTypesOf: 't1' in: methodUnderTest includesOnly: 1 class.

	! !

!AdditionalMethodStateTest methodsFor: 'tests' stamp: 'HAW 28/Feb/2019, 8:46:36 pm (UTC)'!
test06MethodWithRemoveVectorVariablesAreInitializedCorrectly

	| methodUnderTest tempInRemoteVectorName tempNotInRemoveVectorName |

	methodUnderTest := self initializeTypeInfoFor: #m04_two_temps_one_temp_in_remote_vector.
	self m04_two_temps_one_temp_in_remote_vector.
	tempNotInRemoveVectorName := 't1'.
	tempInRemoteVectorName := 't2'.

	self assertRawTypesOf: tempInRemoteVectorName in: methodUnderTest includesOnly: 1.0 class.
	self assertRawTypesOf: tempNotInRemoveVectorName in: methodUnderTest includesOnly: 1 class.

	self assert: methodUnderTest properties remoteVectorRawTypes size equals: 1.
	self assert: methodUnderTest properties variablesRawTypes size equals: 1.	! !

!AdditionalMethodStateTest methodsFor: 'tests' stamp: 'HAW 28/Feb/2019, 8:48:25 pm (UTC)'!
test07RemoteVectorRawTypesIsNilWhenMethodHasNoVariableInRemoteVector

	| methodUnderTest |

	methodUnderTest := self initializeTypeInfoFor: #m02_one_argument:.

	self assert: methodUnderTest properties remoteVectorRawTypes isNil.
	self assert: methodUnderTest properties variableNameToRemoteVectorTypeIndex isNil.! !

!AdditionalMethodStateTest methodsFor: 'tests' stamp: 'HAW 28/Feb/2019, 8:48:49 pm (UTC)'!
test08VariableRawTypesIsNilWhenMethodHasNoVariableButHasInRemoteVector

	| methodUnderTest |

	methodUnderTest := self initializeTypeInfoFor: #m05_only_temp_in_remote_vector.

	self assert: methodUnderTest properties variablesRawTypes isNil.
	self assert: methodUnderTest properties variableNameToTypeIndex isNil.! !

!AdditionalMethodStateTest methodsFor: 'tests' stamp: 'HAW 28/Feb/2019, 8:49:27 pm (UTC)'!
test09CanGetRawTypesWhenMethodHasNoVariableButHasInRemoteVector

	| methodUnderTest |

	methodUnderTest := self initializeTypeInfoFor: #m05_only_temp_in_remote_vector.

	self assert: (methodUnderTest properties rawTypesOf: 't1' ifAbsent: [ nil ]) notNil! !

!AdditionalMethodStateTest methodsFor: 'test data' stamp: 'HAW 28/Feb/2019, 8:42:05 pm (UTC)'!
initializeTypeInfoFor: aSelector

	| methodUnderTest |

	methodUnderTest := self class >> aSelector.
	methodUnderTest initializeTypeInformation.

	^methodUnderTest! !

!AdditionalMethodStateTest methodsFor: 'test data' stamp: 'HAW 28/Feb/2019, 8:16:11 pm (UTC)'!
m01_no_arguments_no_temporaries! !

!AdditionalMethodStateTest methodsFor: 'test data' stamp: 'HAW 27/Feb/2019, 9:26:31 pm (UTC)'!
m02_one_argument: arg1! !

!AdditionalMethodStateTest methodsFor: 'test data' stamp: 'HAW 27/Feb/2019, 9:50:09 pm (UTC)'!
m03_one_temp_two_arguments: arg1 arg2: arg2

	| t1 |

	t1 := 1.

	^t1! !

!AdditionalMethodStateTest methodsFor: 'test data' stamp: 'HAW 28/Feb/2019, 7:26:38 pm (UTC)'!
m04_two_temps_one_temp_in_remote_vector

	| t1 t2 |

	t1 := 1.
	[ t2 := t1 +  1.0 ] value.

	^t2! !

!AdditionalMethodStateTest methodsFor: 'test data' stamp: 'HAW 28/Feb/2019, 8:27:28 pm (UTC)'!
m05_only_temp_in_remote_vector

	| t1 |

	[ t1 := 10 ] value.

	^t1! !

!AdditionalMethodStateTest methodsFor: 'assertions' stamp: 'HAW 28/Feb/2019, 8:46:52 pm (UTC)'!
assertRawTypesOf: aVariableName in: method includesOnly: aType

	| types |

	types := (method properties rawTypesOf: aVariableName ifAbsent: [ self error: 'not found' ]) reject: [ :type | type isNil ].

	self assert: types size equals: 1.
	self assert: (types includes: aType).
! !

!AdditionalMethodStateTest class methodsFor: 'as yet unclassified' stamp: 'HAW 28/Feb/2019, 8:27:35 pm (UTC)'!
acreateMethodVariableRawTypesFor: variableName in: method

	(variableName = 'arg1' and: [ method selector = #m02_one_argument: ]) ifTrue: [ ^{ Integer } ].
	(variableName = 'arg1' and: [ method selector = #m03_one_temp_two_arguments:arg2: ]) ifTrue: [ ^{ SmallInteger } ].
	(variableName = 'arg2' and: [ method selector = #m03_one_temp_two_arguments:arg2: ]) ifTrue: [ ^{ LargeNegativeInteger } ].
	(variableName = 't1' and: [ method selector = #m03_one_temp_two_arguments:arg2: ]) ifTrue: [ ^{ LargePositiveInteger } ].

	! !

!AutoCompleterDocumentationTest methodsFor: 'test objects' stamp: 'HAW 20/Dec/2026, 10:42:03 pm (UTC)'!
answer: anObject

	^anObject! !

!AutoCompleterDocumentationTest methodsFor: 'test objects' stamp: 'HAW 20/Dec/2026, 10:42:25 pm (UTC)'!
answerItself

	^self! !

!AutoCompleterDocumentationTest methodsFor: 'test objects' stamp: 'HAW 20/Dec/2026, 10:42:03 pm (UTC)'!
answerMethod

	^self class >> #answer:! !

!AutoCompleterDocumentationTest methodsFor: 'setUp/tearDown' stamp: 'HAW 20/Dec/2026, 10:42:03 pm (UTC)'!
setUp

	super setUp.

	self answerMethod returnTypeInfo removeAllTypes.
	(self answerMethod typeInfoOfVariableNamed: 'anObject') removeAllTypes! !

!AutoCompleterDocumentationTest methodsFor: 'assertions' stamp: 'HAW 20/Dec/2026, 10:42:03 pm (UTC)'!
assertDocumentationOfAnswerShows: aTypeDescription

	self
		assert: self answerMethod liveTypingAutoCompleterDocumentation asString
		equals: self class name, '>>answer: anObject ', aTypeDescription, String newLineString, '^ ', aTypeDescription! !

!AutoCompleterDocumentationTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 10:42:03 pm (UTC)'!
test01AClassIsShownByItsName

	self answer: 1.

	self assertDocumentationOfAnswerShows: '<SmallInteger>'! !

!AutoCompleterDocumentationTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 10:42:14 pm (UTC)'!
test02RelatedClassesAreShownByTheirCommonSuperclass

	self answer: 1; answer: 1/2.

	self assertDocumentationOfAnswerShows: '<Number # ... >'! !

!AutoCompleterDocumentationTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 10:42:25 pm (UTC)'!
test03ATypeThatDependsOnTheReceiverIsShownByItsName

	self
		assert: (self class >> #answerItself) liveTypingAutoCompleterDocumentation asString
		equals: self class name, '>>answerItself', String newLineString, '^ <self>'! !

!AutoCompleterDocumentationTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 10:42:33 pm (UTC)'!
test04NoTypesAreShownAsUnknown

	self assertDocumentationOfAnswerShows: '<?>'! !

!AutoCompleterDocumentationTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 10:42:43 pm (UTC)'!
test05UnrelatedClassesAreListed

	self answer: 1; answer: 'hello'.

	self assertDocumentationOfAnswerShows: '<any # SmallInteger | String>'! !

!AutoCompleterDocumentationTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 10:42:54 pm (UTC)'!
test06AClassAndNilAreShownAsTheClassOrNil

	self answer: 1; answer: nil.

	self assertDocumentationOfAnswerShows: '<SmallInteger|nil>'! !

!AutoCompleterDocumentationTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 10:44:06 pm (UTC)'!
test07RelatedClassesAndNilAreShownAsTheirCommonSuperclassOrNil

	self answer: 1; answer: 1/2; answer: nil.

	self assertDocumentationOfAnswerShows: '<Number|nil # ... >'! !

!AutoCompleterDocumentationTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 10:44:16 pm (UTC)'!
test08UnrelatedClassesAndNilAreListedWithoutNil

	self answer: 1; answer: 'hello'; answer: nil.

	self assertDocumentationOfAnswerShows: '<any|nil # SmallInteger | String>'! !

!AutoCompleterDocumentationTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 10:44:41 pm (UTC)'!
test09OnlyNilIsShownAsNil

	self answer: nil.

	self assertDocumentationOfAnswerShows: '<nil>'! !

!AutoCompleterDocumentationTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 10:45:20 pm (UTC)'!
test10MoreThanFiveUnrelatedClassesAreCutWithAnEllipsis

	self answer: 1; answer: 'hello'; answer: $a; answer: true; answer: 3.5; answer: #().

	self assertDocumentationOfAnswerShows: '<any # SmallInteger | String | Character | True | SmallFloat64 | ...>'! !

!BalloonTypeInfoTest methodsFor: 'balloons' stamp: 'HAW 17/Dec/2026, 10:25:10 pm (UTC)'!
balloonTypeInfoOfTheExpressionReturnedBy: aSelector

	| methodNode |

	methodNode := (self class >> aSelector) methodNode.

	^SmalltalkEditor new
		balloonTypeInfoOf: methodNode block statements last expr
		in: methodNode
		definedAt: self class! !

!BalloonTypeInfoTest methodsFor: 'balloons' stamp: 'HAW 17/Dec/2026, 10:24:44 pm (UTC)'!
balloonTypeInfoOfTheMethod: aMethod

	| methodNode |

	methodNode := aMethod methodNode.

	^SmalltalkEditor new balloonTypeInfoOf: methodNode in: methodNode definedAt: aMethod methodClass! !

!BalloonTypeInfoTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 10:24:44 pm (UTC)'!
test01BalloonOfAMethodNotAnnotatingTypesTellsWhyItHasNoType

	| method |

	method := TypeCheckerTestMethods >> #methodNotAnnotatingTypes.

	self
		assert: (self balloonTypeInfoOfTheMethod: method)
		equals: 'Could not get type because: ', (MethodNotAnnotatingTypes for: method) messageText! !

!BalloonTypeInfoTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 10:24:54 pm (UTC)'!
test02BalloonOfAMethodWhoseReturnDependsOnTheReceiverShowsHowItDepends

	self assert: (self balloonTypeInfoOfTheMethod: Behavior >> #new) equals: '<instance>', String newLineString! !

!BalloonTypeInfoTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 10:25:10 pm (UTC)'!
test03BalloonOfANodeThatHeldMoreThanFiveClassesListsFiveAndAnEllipsis

	(self class >> #returnTemporaryHolding:) initializeTypeInformation.
	{1. 'hello'. #symbol. 3.5. 1/2. $a} do: [ :anObject | self returnTemporaryHolding: anObject ].

	self
		assert: (self balloonTypeInfoOfTheExpressionReturnedBy: #returnTemporaryHolding:)
		equals: '<any # SmallInteger | String | Symbol | SmallFloat64 | Fraction | ...>', String newLineString! !

!BalloonTypeInfoTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 10:25:23 pm (UTC)'!
test04BalloonOfAnInstanceVariableTheClassDoesNotDefineTellsItWasNotFound

	self
		assert: (SmalltalkEditor new balloonTypeInfoOfInstanceVariableNamed: 'notDefined' in: self class)
		equals: 'notDefined not found in ', self class name! !

!BalloonTypeInfoTest methodsFor: 'tests' stamp: 'HAW 18/Dec/2026, 7:23:46 pm (UTC)'!
test05BalloonOfAMethodReturningSelfShowsSelf

	self assert: (self balloonTypeInfoOfTheMethod: Object >> #yourself) equals: '<self>', String newLineString! !

!BalloonTypeInfoTest methodsFor: 'tests' stamp: 'HAW 18/Dec/2026, 7:23:55 pm (UTC)'!
test06BalloonOfAMethodReturningTheClassOfItsReceiverShowsClass

	self assert: (self balloonTypeInfoOfTheMethod: Object >> #class) equals: '<class>', String newLineString! !

!BalloonTypeInfoTest methodsFor: 'tests' stamp: 'HAW 18/Dec/2026, 7:24:09 pm (UTC)'!
test07BalloonOfANodeThatHeldClassesAndNilShowsNilNextToTheirCommonSuperclass

	(self class >> #returnTemporaryHolding:) initializeTypeInformation.
	{1. 3.5. nil} do: [ :anObject | self returnTemporaryHolding: anObject ].

	self
		assert: (self balloonTypeInfoOfTheExpressionReturnedBy: #returnTemporaryHolding:)
		equals: '<Number|nil # SmallInteger | SmallFloat64>', String newLineString! !

!BalloonTypeInfoTest methodsFor: 'tests' stamp: 'HAW 18/Dec/2026, 7:24:47 pm (UTC)'!
test08BalloonOfAnInstanceVariableThatHeldAClassAndNilShowsNilNextToTheClass

	self class initializeInstanceVariablesRawTypes.
	storedObject := 1.
	storedObject := nil.

	self
		assert: (SmalltalkEditor new balloonTypeInfoOfInstanceVariableNamed: 'storedObject' in: self class)
		equals: '<SmallInteger|nil>', String newLineString! !

!BalloonTypeInfoTest methodsFor: 'test data' stamp: 'HAW 17/Dec/2026, 10:25:10 pm (UTC)'!
returnTemporaryHolding: anObject

	| temporary |

	temporary := anObject.

	^temporary! !

!BrowseActualSelectorsTest methodsFor: 'test data' stamp: 'HAW 21/Dec/2026, 11:32:21 pm (UTC)'!
cascadeTo: anObject

	^anObject printString; implementedOnAll: 1! !

!BrowseActualSelectorsTest methodsFor: 'test data' stamp: 'HAW 21/Dec/2026, 11:31:15 pm (UTC)'!
sendTo: anObject

	^anObject implementedOnAll: 1! !

!BrowseActualSelectorsTest methodsFor: 'setUp/tearDown' stamp: 'HAW 21/Dec/2026, 11:32:21 pm (UTC)'!
setUp

	#(#sendTo: #cascadeTo:) do: [ :aSelector |
		((self class >> aSelector) typeInfoOfVariableNamed: 'anObject') removeAllTypes ]! !

!BrowseActualSelectorsTest methodsFor: 'test objects' stamp: 'HAW 21/Dec/2026, 11:31:15 pm (UTC)'!
browserOf: aBrowseActualSelectorsClass withCursorAt: aSourceCodeFragment in: aSelector

	| method |

	method := self class >> aSelector.

	^aBrowseActualSelectorsClass
		of: method methodNode
		definedIn: self class
		withCursorAt: (method sourceCode asString findString: aSourceCodeFragment)
		in: Morph new! !

!BrowseActualSelectorsTest methodsFor: 'test objects' stamp: 'HAW 22/Dec/2026, 1:09:24 pm (UTC)'!
sendersBrowserOnTheSelectorOf: aSourceCode notSavedIn: aClass

	^self sendersBrowserWithCursorAt: aSourceCode in: aSourceCode notSavedIn: aClass! !

!BrowseActualSelectorsTest methodsFor: 'test objects' stamp: 'HAW 22/Dec/2026, 1:09:23 pm (UTC)'!
sendersBrowserWithCursorAt: aSourceCodeFragment in: aSourceCode notSavedIn: aClass

	| browser |

	browser := BrowseActualSenders
		of: (aClass methodNodeFor: aSourceCode noPattern: false)
		definedIn: aClass
		withCursorAt: (aSourceCode findString: aSourceCodeFragment)
		in: Morph new.
	browser lookUpSentMessageIfNone: [ self fail ].

	^browser! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 11:31:15 pm (UTC)'!
test01ActualImplementorsOfASendUnderTheCursorAreTheOnesOfTheLiveTypeOfItsReceiver

	| browser |

	self sendTo: TypeInfoSibling1TestClass new.
	browser := self browserOf: BrowseActualImplementors withCursorAt: 'implementedOnAll:' in: #sendTo:.

	browser lookUpSentMessageIfNone: [ self fail ].

	self
		assert: browser finder label
		equals: 'Actual Implementors of implementedOnAll: in <TypeInfoSibling1TestClass>'! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 12:11:12 am (UTC)'!
test02ActualImplementorsWithTheCursorOnTheSelectorOfTheMethodAreTheOnesOfItsClass

	| browser |

	browser := self browserOf: BrowseActualImplementors withCursorAt: 'sendTo:' in: #sendTo:.

	browser lookUpSentMessageIfNone: [ self fail ].

	self
		assert: browser finder label
		equals: 'Actual Implementors of sendTo: in <', self class name, '>'! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 11:32:21 pm (UTC)'!
test03ActualImplementorsOfASendInACascadeAreTheOnesOfTheLiveTypeOfTheReceiverOfTheCascade

	| browser |

	self cascadeTo: TypeInfoSibling1TestClass new.
	browser := self browserOf: BrowseActualImplementors withCursorAt: 'implementedOnAll:' in: #cascadeTo:.

	browser lookUpSentMessageIfNone: [ self fail ].

	self
		assert: browser finder label
		equals: 'Actual Implementors of implementedOnAll: in <TypeInfoSibling1TestClass>'! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 11:32:32 pm (UTC)'!
test04ActualLocalImplementorsOfASendUnderTheCursorAreTheOnesOfTheLiveTypeOfItsReceiver

	| browser |

	self sendTo: TypeInfoSibling1TestClass new.
	browser := self browserOf: BrowseActualLocalImplementors withCursorAt: 'implementedOnAll:' in: #sendTo:.

	browser lookUpSentMessageIfNone: [ self fail ].

	self
		assert: browser finder label
		equals: 'Actual Local Implementors of implementedOnAll: in <TypeInfoSibling1TestClass>'! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 11:32:50 pm (UTC)'!
test05ThereIsNoSentMessageWhenTheCursorIsNotOnASend

	| browser isThereNoSentMessage |

	browser := self browserOf: BrowseActualImplementors withCursorAt: '1' in: #sendTo:.
	isThereNoSentMessage := false.

	browser lookUpSentMessageIfNone: [ isThereNoSentMessage := true ].

	self assert: isThereNoSentMessage! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 21/Dec/2026, 11:33:00 pm (UTC)'!
test06TheLiveTypeOfAReceiverThatHeldNothingIsUnknown

	| browser |

	browser := self browserOf: BrowseActualImplementors withCursorAt: 'implementedOnAll:' in: #sendTo:.

	browser lookUpSentMessageIfNone: [ self fail ].

	self
		assert: browser finder label
		equals: 'Actual Implementors of implementedOnAll: in <?>'! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 12:11:12 am (UTC)'!
test07ActualLocalImplementorsWithTheCursorOnTheSelectorOfTheMethodAreItsActualImplementors

	| browser |

	browser := self browserOf: BrowseActualLocalImplementors withCursorAt: 'sendTo:' in: #sendTo:.

	browser lookUpSentMessageIfNone: [ self fail ].

	self
		assert: browser finder label
		equals: 'Actual Implementors of sendTo: in <', self class name, '>'! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 1:07:58 pm (UTC)'!
test08ActualSendersWithTheCursorOnTheSelectorOfAMethodNotSavedYetAreTheOnesOfThatMethodInItsClass

	| browser |

	browser := self sendersBrowserOnTheSelectorOf: 'implementedOnNoClass' notSavedIn: TypeInfoSibling2TestClass.

	self
		assert: browser collector sentImplementors asSet
		equals: (Set with: (NotImplementedMethod class: TypeInfoSibling2TestClass selector: #implementedOnNoClass))! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 12:11:52 am (UTC)'!
test09ActualSendersWithTheCursorOnTheSelectorOfASavedMethodAreTheOnesOfThatMethod

	| browser |

	browser := self browserOf: BrowseActualSenders withCursorAt: 'sendTo:' in: #sendTo:.

	browser lookUpSentMessageIfNone: [ self fail ].

	self
		assert: browser collector sentImplementors asSet
		equals: (Set with: self class >> #sendTo:)! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 12:12:02 am (UTC)'!
test10ActualSendersOfASendUnderTheCursorAreTheOnesOfTheMethodItsReceiverRuns

	| browser |

	self sendTo: TypeInfoSibling1TestClass new.
	browser := self browserOf: BrowseActualSenders withCursorAt: 'implementedOnAll:' in: #sendTo:.

	browser lookUpSentMessageIfNone: [ self fail ].

	self
		assert: browser collector sentImplementors asSet
		equals: (Set with: TypeInfoSibling1TestClass >> #implementedOnAll:)! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 1:08:10 pm (UTC)'!
test11TheReceiverTypeIsAskedForTheActualSendersOfAMethodNotSavedYetThatASuperclassImplements

	| browser |

	browser := self sendersBrowserOnTheSelectorOf: 'implementedOnRootOnly: p1' notSavedIn: TypeInfoSibling2TestClass.

	self assert: browser shouldAskForReceiverType! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 1:08:38 pm (UTC)'!
test12TheReceiverTypeIsNotAskedForTheActualSendersOfASavedMethod

	| browser |

	browser := self browserOf: BrowseActualSenders withCursorAt: 'sendTo:' in: #sendTo:.
	browser lookUpSentMessageIfNone: [ self fail ].

	self deny: browser shouldAskForReceiverType! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 1:08:57 pm (UTC)'!
test13TheReceiverTypeIsNotAskedForTheActualSendersOfAMethodNotSavedYetThatNoSuperclassImplements

	| browser |

	browser := self sendersBrowserOnTheSelectorOf: 'implementedOnNoClass' notSavedIn: TypeInfoSibling2TestClass.

	self deny: browser shouldAskForReceiverType! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 1:09:24 pm (UTC)'!
test14TheReceiverTypeIsNotAskedForTheActualSendersOfASendInAMethodNotSavedYet

	| browser |

	browser := self
		sendersBrowserWithCursorAt: 'implementedOnAll:'
		in: 'implementedOnRootOnly: p1

	^self implementedOnAll: p1'
		notSavedIn: TypeInfoSibling2TestClass.

	self deny: browser shouldAskForReceiverType! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 1:09:46 pm (UTC)'!
test15TheQuestionForTheReceiverTypeTellsWhereTheMethodIsNotImplemented

	| browser |

	browser := self sendersBrowserOnTheSelectorOf: 'implementedOnRootOnly: p1' notSavedIn: TypeInfoSibling2TestClass.

	self
		assert: browser receiverTypeQuestion
		equals: 'implementedOnRootOnly: is not implemented in: TypeInfoSibling2TestClass.
Browse the senders when the receiver''s type is:'! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 1:10:30 pm (UTC)'!
test16TheReceiverTypeCanBeTheClassOfTheMethodOrTheSuperclassThatImplementsIt

	| browser |

	browser := self sendersBrowserOnTheSelectorOf: 'implementedOnRootOnly: p1' notSavedIn: TypeInfoSibling2TestClass.

	self
		assert: (browser receiverTypeOptions collect: [ :anOption | anOption key ])
		equals: {
			'TypeInfoSibling2TestClass, where it is not implemented yet'.
			'TypeInfoRootTestClass, the superclass that implements it' }! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 1:10:50 pm (UTC)'!
test17ChoosingTheClassOfTheMethodAsReceiverTypeIsForTheActualSendersOfTheMethodInThatClass

	| browser |

	browser := self sendersBrowserOnTheSelectorOf: 'implementedOnRootOnly: p1' notSavedIn: TypeInfoSibling2TestClass.

	self
		assert: browser receiverTypeOptions first value
		equals: (NotImplementedMethod class: TypeInfoSibling2TestClass selector: #implementedOnRootOnly:)! !

!BrowseActualSelectorsTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 1:11:00 pm (UTC)'!
test18ChoosingTheSuperclassAsReceiverTypeIsForTheActualSendersOfTheMethodItImplements

	| browser |

	browser := self sendersBrowserOnTheSelectorOf: 'implementedOnRootOnly: p1' notSavedIn: TypeInfoSibling2TestClass.

	self
		assert: browser receiverTypeOptions second value
		equals: TypeInfoRootTestClass >> #implementedOnRootOnly:! !

!ClosureVariablesTest methodsFor: 'as yet unclassified' stamp: 'HAW 2/Jan/2019, 8:58:04 pm (UTC)'!
methodWithoutClosure: p1

	| t1 t2 |

	t1 := p1.
	t2 := t1 + 1.

	^t2! !

!ClosureVariablesTest methodsFor: 'as yet unclassified' stamp: 'HAW 2/Jan/2019, 9:00:09 pm (UTC)'!
testOneArrayForTypesIsCreatedWhenAMethodHasNoClosures

	| method |
	method := self class>>#methodWithoutClosure:.
	method initializeTypeInformation! !

!DynamicTypesTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 4:10:40 pm (UTC)'!
test01TypeConvertionForAClassReturnsSameClass

	self assert: (Object asTypeFor: Array) equals: Object! !

!DynamicTypesTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 4:11:14 pm (UTC)'!
test02TypeConvertionForSelfTypeReturnsReceiversType

	self assert: (SelfType new asTypeFor: Array) equals: Array! !

!DynamicTypesTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 4:11:52 pm (UTC)'!
test03TypeConvertionForClassTypeReturnsReceiversTypeClass

	self assert: (ClassType new asTypeFor: Array) equals: Array class! !

!DynamicTypesTest methodsFor: 'tests' stamp: 'HAW 18/Jan/2019, 1:23:19 pm (UTC)'!
test04ClassMessageSendChainsClassType

	|  method types |

	"To be sure that collects the return type - Hernan"
	self twoClassMessageSend.

	method := self class>>#twoClassMessageSend.
	types := method methodNode block statements first expr typesIn: method addingIncompleteTypeInfoTo: Set new.

	self assert: types size equals: 1.
	self assert: types anyOne equals: Metaclass.
	self assert: method returnTypes asSet equals: types
	! !

!DynamicTypesTest methodsFor: 'tests' stamp: 'HAW 18/Jan/2019, 1:08:27 pm (UTC)'!
test05TypeConvertionForInstanceTypeReturnsMetaclassSoleInstance

	self assert: (InstanceType new asTypeFor: Array class) equals: Array ! !

!DynamicTypesTest methodsFor: 'tests' stamp: 'HAW 18/Jan/2019, 1:23:35 pm (UTC)'!
test06newTypeIsMetaclassSoleInstance

	| method types |

	"To be sure that collects the return type - Hernan"
	self createNewInstance.

	method := self class>>#createNewInstance.
	types := method methodNode block statements first expr typesIn: method addingIncompleteTypeInfoTo: Set new.

	self assert: types size equals: 1.
	self assert: types anyOne equals: self class.
	self assert: method returnTypes asSet equals: types
! !

!DynamicTypesTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 6:13:44 pm (UTC)'!
test07InstanceTypeReturnsClassWhenIsKindOfOfBehaviorButNotMeta

	self assert: (InstanceType new asTypeFor: Behavior) equals: Behavior.
	self assert: (InstanceType new asTypeFor: ClassDescription) equals: ClassDescription.
	self assert: (InstanceType new asTypeFor: Class) equals: Class.
	self assert: (InstanceType new asTypeFor: Metaclass) equals: Metaclass.
! !

!DynamicTypesTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 6:02:49 pm (UTC)'!
test08InstanceTypeErrorsWhenUsedWithNoBehavior

	self
		should: [ InstanceType new asTypeFor: Object ]
		raise: Error - MessageNotUnderstood
		withMessageText: InstanceType onlyBehaviorsCanBeConvertedToInstanceTypeErrorDescription! !

!DynamicTypesTest methodsFor: 'tests' stamp: 'HAW 28/Jun/2020, 9:17:15 pm (UTC)'!
test09ClassTypeForMetamodelIsMetaclass

	self assert: Metaclass equals: (ClassType new asTypeFor: Behavior ).
	self assert: Metaclass equals: (ClassType new asTypeFor: ClassDescription ).
	self assert: Metaclass equals: (ClassType new asTypeFor: Class).
	self assert: Metaclass equals: (ClassType new asTypeFor: Metaclass ).
	! !

!DynamicTypesTest methodsFor: 'tests' stamp: 'HAW 17/Jan/2019, 6:36:25 pm (UTC)'!
twoClassMessageSend

	^self class class! !

!DynamicTypesTest methodsFor: 'test data' stamp: 'HAW 18/Jan/2019, 1:19:57 pm (UTC)'!
createNewInstance

	^self class new! !

!InstanceVariablesTypesTest methodsFor: 'tests' stamp: 'HAW 3/Apr/2024, 6:42:13 pm (UTC)'!
test01InstanceVariablesTypesIsInitializedWithAnArrayOfClassInstSize

	self class initializeInstanceVariablesRawTypes.

	self assert: self class instanceVariablesRawTypes size equals: self class instSize.
	self class instanceVariablesRawTypes withIndexDo: [ :instVarTypes :index |
		index = 4 "assertCount"
			ifTrue: [
				self assert: instVarTypes first equals: SmallInteger.
				instVarTypes allButFirst allSatisfy: [ :aType | aType isNil ]]
			ifFalse: [ index = self class instSize
				ifTrue: [ self assert: instVarTypes isNil ]
				ifFalse: [ self assert: (instVarTypes allSatisfy: [ :aType | aType isNil ])]]]
	! !

!InstanceVariablesTypesTest methodsFor: 'tests' stamp: 'HAW 16/Oct/2018, 4:06:09 am (UTC)'!
test02InitializeInstanceVariablesTypesWithAllInstancesStoreCurrentClassInstancesTypes

	| testSelectorTypes |

	self class initializeInstanceVariablesRawTypesWithAllInstances.

	self assert: self class instanceVariablesRawTypes size equals: self class instSize.
	testSelectorTypes := self class instanceVariablesTypes typeInfoOf: 'testSelector'.
	self assert: 1 equals: testSelectorTypes typesSize.
	self assert: (testSelectorTypes typesIncludes: Symbol)! !

!InstanceVariablesTypesTest methodsFor: 'tests' stamp: 'HAW 16/Oct/2018, 4:05:51 am (UTC)'!
test03TypesOfDifferentInstVarsAreStoredCorrectly

	| instVar1Types instVar2Types |

	self class initializeInstanceVariablesRawTypes.

	instVar1 := 'hello'.
	instVar2 := 1.

	instVar1Types := self class instanceVariablesTypes typeInfoOf: 'instVar1'.
	self assert: instVar1Types typesSize equals: 1.
	self assert: (instVar1Types typesIncludes: instVar1 class).

	instVar2Types := self class instanceVariablesTypes typeInfoOf: 'instVar2'.
	self assert: instVar2Types typesSize equals: 1.
	self assert: (instVar2Types typesIncludes: instVar2 class).
	! !

!InstanceVariablesTypesTest methodsFor: 'tests' stamp: 'HAW 16/Oct/2018, 4:05:51 am (UTC)'!
test04MoreThanOneTypeAreStoredCorrectlyInDifferentInstVars

	| instVar1Types instVar2Types |

	self class initializeInstanceVariablesRawTypes.

	instVar1 := 'hello'.
	instVar1 := #hello.
	instVar2 := 1.
	instVar2 := 1/2.

	instVar1Types := self class instanceVariablesTypes typeInfoOf: 'instVar1'.
	self assert: instVar1Types typesSize equals: 2.
	self assert: (instVar1Types typesIncludes: 'hello' class).
	self assert: (instVar1Types typesIncludes: #hello class).

	instVar2Types := self class instanceVariablesTypes typeInfoOf: 'instVar2'.
	self assert: instVar2Types typesSize equals: 2.
	self assert: (instVar2Types typesIncludes: 1 class).
	self assert: (instVar2Types typesIncludes: (1/2) class).
	! !

!InstanceVariablesTypesTest methodsFor: 'tests' stamp: 'HAW 16/Oct/2018, 4:05:51 am (UTC)'!
test05TypesAreStoredUpToInstVarTypesSize

	| instVar3Types |

	"See self class>>#createInstanceVariableTypesFor: - Hernan"
	self class initializeInstanceVariablesRawTypes.

	instVar3 := 'hello'.
	instVar3 := #hello.

	instVar3Types := self class instanceVariablesTypes typeInfoOf: 'instVar3'.
	self assert: instVar3Types typesSize equals: 1.
	self assert: (instVar3Types typesIncludes: 'hello' class).

		! !

!InstanceVariablesTypesTest methodsFor: 'tests' stamp: 'HAW 16/Oct/2018, 4:05:51 am (UTC)'!
test06NoTypesAreStoredWhenInstVarTypesIsNil

	| instVar4Types |

	"See self class>>#createInstanceVariableTypesFor: - Hernan"
	self class initializeInstanceVariablesRawTypes.

	instVar4 := 'hello'.
	instVar4 := #hello.

	instVar4Types := self class instanceVariablesTypes typeInfoOf: 'instVar4'.
	self assert: instVar4Types isTypesEmpty.

		! !

!InstanceVariablesTypesTest methodsFor: 'tests' stamp: 'HAW 16/Oct/2018, 4:05:51 am (UTC)'!
test07CommonSupertypeOfReturnsSupertypeOfStoredTypes

	| commonSupertype |

	self class initializeInstanceVariablesRawTypes.

	instVar2 := 1.
	instVar2 := 1/2.

	commonSupertype := self class instanceVariablesTypes commonSupertypeOf: 'instVar2'.
	self assert: commonSupertype equals: Number! !

!InstanceVariablesTypesTest methodsFor: 'tests' stamp: 'HAW 16/Oct/2018, 4:05:51 am (UTC)'!
test08CommonSupertypeIfNoTypesEvaluatesAlternativeBlockWhenNoTypeHasBeenStore

	| commonSupertype |

	self class initializeInstanceVariablesRawTypes.

	commonSupertype := self class instanceVariablesTypes commonSupertypeOf: 'instVar4' ifNoTypes: [ Array ].
	self assert: commonSupertype equals: Array! !

!InstanceVariablesTypesTest methodsFor: 'tests' stamp: 'HAW 16/Oct/2018, 2:01:03 am (UTC)'!
test09EvaluatesIfAbsentBlockWhenAskTypeInfoForNonExistingInstVar

	self class instanceVariablesTypes typeInfoOf: 'xyz' ifAbsent: [ ^self ].
	self fail! !

!InstanceVariablesTypesTest class methodsFor: 'as yet unclassified' stamp: 'HAW 3/Apr/2024, 6:38:01 pm (UTC)'!
instanceVariableRawTypesSizeFor: anInstVarName

	anInstVarName = 'instVar3' ifTrue: [ ^ 1 ].
	anInstVarName = 'instVar4' ifTrue: [ ^ 0 ].

	^super instanceVariableRawTypesSizeFor: anInstVarName! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 12/Sep/2026, 10:54:19 pm (UTC)'!
test01LiveTypeOfNoClassesPrintsAsUnknown

	self assert: (LiveType for: #()) printString equals: '<?>'! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 12/Sep/2026, 10:55:32 pm (UTC)'!
test02LiveTypeOfOneClassPrintsItsName

	self assert: (LiveType for: {SmallInteger}) printString equals: '<SmallInteger>'! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 12/Sep/2026, 10:56:22 pm (UTC)'!
test03LiveTypeOfClassesWithACommonSuperclassPrintsItBeforeThem

	self
		assert: (LiveType for: {SmallInteger. Float}) printString
		equals: '<Number # SmallInteger | Float>'! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 12/Sep/2026, 11:00:20 pm (UTC)'!
test04LiveTypeOfAClassAndItsSubclassPrintsTheClassBeforeThem

	self
		assert: (LiveType for: {Symbol. String}) printString
		equals: '<String # Symbol | String>'! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 12/Sep/2026, 11:00:58 pm (UTC)'!
test05LiveTypeOfClassesWhoseCommonSuperclassIsObjectPrintsAnyBeforeThem

	self
		assert: (LiveType for: {SmallInteger. String}) printString
		equals: '<any # SmallInteger | String>'! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 12/Sep/2026, 11:03:58 pm (UTC)'!
test06SelectorsOfAStructuralLiveTypeAreTheOnesItsClassesShareBelowObject

	| selectors |

	selectors := (LiveType for: {Magnitude. Collection}) selectors.

	self assert: selectors asSet equals: (Magnitude selectors intersection: Collection selectors) asSet! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 12/Sep/2026, 11:05:25 pm (UTC)'!
test07LiveTypeOfClassesIncludingNilPrintsNilNextToTheirCommonSuperclass

	self
		assert: (LiveType for: {SmallInteger. UndefinedObject. Float}) printString
		equals: '<Number|nil # SmallInteger | Float>'! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 12/Sep/2026, 11:07:38 pm (UTC)'!
test08LiveTypeOfOneClassAndNilPrintsNilNextToTheClass

	self
		assert: (LiveType for: {SmallInteger. UndefinedObject}) printString
		equals: '<SmallInteger|nil>'! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 12/Sep/2026, 11:08:13 pm (UTC)'!
test09LiveTypeOfOnlyNilPrintsNil

	self assert: (LiveType for: {UndefinedObject}) printString equals: '<nil>'! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 10:21:36 pm (UTC)'!
test10PrintingAListingOfLessClassesThanTheTypeHasEndsWithAnEllipsis

	self
		assert: ((LiveType for: {SmallInteger. Float. Fraction}) printStringListingUpTo: 2)
		equals: '<Number # SmallInteger | Float | ...>'! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 11:50:22 pm (UTC)'!
test11UnionOfTwoLiveTypesPrintsTheirNamesBeforeAllTheirClasses

	| union |

	union := (LiveType for: {SmallInteger. Float}) union: (LiveType for: {String. Symbol}).

	self assert: union printString equals: '<Number | String # SmallInteger | Float | String | Symbol>'! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 11:51:37 pm (UTC)'!
test12UnionOfTheEmptyLiveTypeWithAnotherIsTheOther

	| union |

	union := (LiveType for: #()) union: (LiveType for: {SmallInteger}).

	self assert: union printString equals: '<SmallInteger>'! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 11:52:17 pm (UTC)'!
test13UnionOfALiveTypeWithTheEmptyOneIsTheLiveType

	| union |

	union := (LiveType for: {SmallInteger}) union: (LiveType for: #()).

	self assert: union printString equals: '<SmallInteger>'! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 11:53:50 pm (UTC)'!
test14SelectorsOfAClassLiveTypeAreTheOnesOfTheClassBelowObject

	| expectedSelectors |

	expectedSelectors := Set new
		addAll: Integer selectors;
		addAll: Number selectors;
		addAll: Magnitude selectors;
		yourself.

	self assert: (LiveType for: {Integer}) selectors asSet equals: expectedSelectors! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 11:55:06 pm (UTC)'!
test15SelectorsOfACommonSuperclassLiveTypeAreTheOnesItsClassesShareBelowObject

	| expectedSelectors |

	expectedSelectors := Set new
		addAll: Number selectors;
		addAll: Magnitude selectors;
		addAll: (Integer selectors intersection: Float selectors);
		yourself.

	self assert: (LiveType for: {Integer. Float}) selectors asSet equals: expectedSelectors! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 11:56:21 pm (UTC)'!
test16SelectorsOfAUnionLiveTypeAreTheOnesItsTypesShare

	| union |

	union := (LiveType for: {Magnitude}) union: (LiveType for: {Collection}).

	self assert: union selectors asSet equals: (Magnitude selectors intersection: Collection selectors) asSet! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 11:56:59 pm (UTC)'!
test17SelectorsOfANilableLiveTypeAreTheOnesOfTheTypeWithoutNil

	self
		assert: (LiveType for: {Integer. UndefinedObject}) selectors asSet
		equals: (LiveType for: {Integer}) selectors asSet! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 14/Sep/2026, 12:09:21 am (UTC)'!
test18UnionOfANilableLiveTypeWithAnotherIsTheNilableUnionOfBoth

	| union |

	union := (LiveType for: {SmallInteger. UndefinedObject}) union: (LiveType for: {String}).

	self assert: union printString equals: '<SmallInteger | String|nil # SmallInteger | String>'! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 30/Sep/2026, 4:32:27 pm (UTC)'!
test19UnionOfALiveTypeWithANilableOneIsTheNilableUnionOfBoth

	| union |

	union := (LiveType for: {String}) union: (LiveType for: {SmallInteger. UndefinedObject}).

	self assert: union printString equals: '<String | SmallInteger|nil # String | SmallInteger>'! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 30/Sep/2026, 4:33:03 pm (UTC)'!
test20UnionOfTwoNilableLiveTypesPrintsNilOnce

	| union |

	union := (LiveType for: {SmallInteger. UndefinedObject}) union: (LiveType for: {String. UndefinedObject}).

	self assert: union printString equals: '<SmallInteger | String|nil # SmallInteger | String>'! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 30/Sep/2026, 4:34:09 pm (UTC)'!
test21LiveTypesOfTheSameClassAreEqual

	self assert: (LiveType for: {SmallInteger}) equals: (LiveType for: {SmallInteger})! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 30/Sep/2026, 4:34:56 pm (UTC)'!
test22LiveTypesOfDifferentClassesAreNotEqual

	self deny: (LiveType for: {SmallInteger}) = (LiveType for: {String})! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 30/Sep/2026, 4:35:14 pm (UTC)'!
test23LiveTypesOfTheSameClassesCollectedInDifferentOrderAreEqual

	self assert: (LiveType for: {SmallInteger. Float}) equals: (LiveType for: {Float. SmallInteger})! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 30/Sep/2026, 4:35:31 pm (UTC)'!
test24EqualLiveTypesHaveTheSameHash

	self assert: (LiveType for: {SmallInteger. Float}) hash equals: (LiveType for: {Float. SmallInteger}) hash! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 30/Sep/2026, 4:35:53 pm (UTC)'!
test25UnionsOfDifferentLiveTypesOverTheSameClassesAreNotEqual

	| unionOfNumbersAndString unionOfEachClass |

	unionOfNumbersAndString := (LiveType for: {SmallInteger. Float}) union: (LiveType for: {String}).
	unionOfEachClass := ((LiveType for: {SmallInteger}) union: (LiveType for: {Float})) union: (LiveType for: {String}).

	self deny: unionOfNumbersAndString = unionOfEachClass! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 30/Sep/2026, 4:36:32 pm (UTC)'!
test26NilableLiveTypesOfDifferentTypesOverTheSameClassesAreNotEqual

	| nilableUnion nilableStructuralType |

	nilableUnion := ((LiveType for: {SmallInteger}) union: (LiveType for: {String})) orNil.
	nilableStructuralType := LiveType for: {SmallInteger. String. UndefinedObject}.

	self deny: nilableUnion = nilableStructuralType! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 30/Sep/2026, 4:37:41 pm (UTC)'!
test27UnionOfALiveTypeWithAnEqualOneIsTheLiveType

	| union |

	union := (LiveType for: {SmallInteger}) union: (LiveType for: {SmallInteger}).

	self assert: union equals: (LiveType for: {SmallInteger})! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 30/Sep/2026, 4:38:19 pm (UTC)'!
test28UnionOfAUnionWithALiveTypeItAlreadyUnitesIsTheSameUnion

	| union |

	union := (LiveType for: {SmallInteger}) union: (LiveType for: {String}).

	self assert: (union union: (LiveType for: {String})) equals: union! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 10:22:32 pm (UTC)'!
test29LiveTypesThatDependOnTheReceiverInDifferentWaysAreNotEqual

	self deny: (LiveType for: {ClassType new}) = (LiveType for: {InstanceType new})! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 10:22:55 pm (UTC)'!
test30LiveTypesThatDependOnTheReceiverInTheSameWayAreEqual

	self assert: (LiveType for: {ClassType new}) equals: (LiveType for: {ClassType new})! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 12:43:42 pm (UTC)'!
test31EqualUnionsHaveTheSameHash

	| union equalUnion |

	union := (LiveType for: {SmallInteger}) union: (LiveType for: {String}).
	equalUnion := (LiveType for: {String}) union: (LiveType for: {SmallInteger}).

	self assert: union hash equals: equalUnion hash! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 12:43:50 pm (UTC)'!
test32EqualNilableLiveTypesHaveTheSameHash

	self
		assert: (LiveType for: {SmallInteger. UndefinedObject}) hash
		equals: (LiveType for: {UndefinedObject. SmallInteger}) hash! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 12:43:59 pm (UTC)'!
test33LiveTypesThatDependOnTheReceiverInTheSameWayHaveTheSameHash

	self assert: (LiveType for: {ClassType new}) hash equals: (LiveType for: {ClassType new}) hash! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 7:34:11 pm (UTC)'!
test34LiveTypeOfTheSelfTypeIsTheSelfType

	self assert: (LiveType for: {SelfType new}) equals: SelfType new! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 7:35:45 pm (UTC)'!
test35LiveTypeOfTheClassTypeIsTheClassType

	self assert: (LiveType for: {ClassType new}) equals: ClassType new! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 7:36:14 pm (UTC)'!
test36LiveTypeOfTheInstanceTypeIsTheInstanceType

	self assert: (LiveType for: {InstanceType new}) equals: InstanceType new! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 2:17:37 pm (UTC)'!
test37ALiveTypeCanBeKindOfASuperclassOfOneOfItsClasses

	self assert: ((LiveType for: { SmallInteger. String }) canBeKindOf: Integer)! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 2:18:00 pm (UTC)'!
test38ALiveTypeCanNotBeKindOfAClassNoneOfItsClassesInheritsFrom

	self deny: ((LiveType for: { SmallInteger. String }) canBeKindOf: Date)! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 2:18:19 pm (UTC)'!
test39ALiveTypeThatCanBeNilCanBeKindOfTheClassOfNil

	self assert: ((LiveType for: { SmallInteger. UndefinedObject }) canBeKindOf: UndefinedObject)! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 2:18:29 pm (UTC)'!
test40ALiveTypeCanBeMemberOfOneOfItsClasses

	self assert: ((LiveType for: { SmallInteger. String }) canBeMemberOf: SmallInteger)! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 22/Dec/2026, 2:18:49 pm (UTC)'!
test41ALiveTypeCanNotBeMemberOfASuperclassOfItsClasses

	self deny: ((LiveType for: { SmallInteger. String }) canBeMemberOf: Integer)! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 28/Dec/2026, 6:28:43 pm (UTC)'!
test42CommonSuperclassOfRelatedClassesIsTheClassTheyAllInheritFrom

	self
		assert: ((LiveType for: { SmallInteger. Fraction }) commonSuperclassIfNone: [ self fail ])
		equals: Number! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 28/Dec/2026, 6:29:08 pm (UTC)'!
test43CommonSuperclassOfOneClassIsThatClass

	self
		assert: ((LiveType for: { SmallInteger }) commonSuperclassIfNone: [ self fail ])
		equals: SmallInteger! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 28/Dec/2026, 6:29:26 pm (UTC)'!
test44CommonSuperclassOfUnrelatedClassesIsObject

	self
		assert: ((LiveType for: { SmallInteger. String }) commonSuperclassIfNone: [ self fail ])
		equals: Object! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 28/Dec/2026, 6:29:47 pm (UTC)'!
test45ThereIsNoCommonSuperclassWhenNothingWasHeld

	self
		assert: ((LiveType for: #()) commonSuperclassIfNone: [ #none ])
		equals: #none! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 28/Dec/2026, 6:30:06 pm (UTC)'!
test46CommonSuperclassIgnoresNil

	self
		assert: ((LiveType for: { SmallInteger. Fraction. UndefinedObject }) commonSuperclassIfNone: [ self fail ])
		equals: Number! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 28/Dec/2026, 6:30:25 pm (UTC)'!
test47ThereIsNoCommonSuperclassWhenOnlyNilWasHeld

	self
		assert: ((LiveType for: { UndefinedObject }) commonSuperclassIfNone: [ #none ])
		equals: #none! !

!LiveTypeTest methodsFor: 'tests' stamp: 'HAW 28/Dec/2026, 6:30:34 pm (UTC)'!
test48ATypeThatDependsOnTheReceiverHasNoCommonSuperclass

	self
		assert: ((LiveType for: { SelfType new }) commonSuperclassIfNone: [ #none ])
		equals: #none! !

!LiveTypingCodeSimulationTest methodsFor: 'tests' stamp: 'HAW 16/Jul/2019, 9:42:27 pm (UTC)'!
test01KeepTypesOfLocalTemporariesI

	| method types |

	method := self class>>#assignmentToLocalTemporary.
	method initializeTypeInformation.

	ContextPart runSimulated: [ self assignmentToLocalTemporary ].

	types := method typesOfVariableNamed: 'temporary'.

	self assert: 1 equals: types size.
	self assert: (types includes: String).! !

!LiveTypingCodeSimulationTest methodsFor: 'tests' stamp: 'HAW 16/Jul/2019, 9:42:53 pm (UTC)'!
test02KeepTypesOfRemoteTemporaries

	| method types |

	method := self class>>#assignmentToRemoteTemporary.
	method initializeTypeInformation.

	ContextPart runSimulated: [ self assignmentToRemoteTemporary ].

	types := method typesOfVariableNamed: 'remoteTemp'.

	self assert: 1 equals: types size.
	self assert: (types includes: String).

	types := method typesOfVariableNamed: 'localTemp'.

	self assert: 1 equals: types size.
	self assert: (types includes: SmallInteger).! !

!LiveTypingCodeSimulationTest methodsFor: 'tests' stamp: 'HAW 16/Jul/2019, 10:01:34 pm (UTC)'!
test03KeepTypesOfParameters

	| method types result |

	method := self class>>#parameter1:parameter2:.
	method initializeTypeInformation.

	ContextPart runSimulated: [ result := self parameter1: 1 parameter2: 'Hello' ].

	self assert: (1/2 + 1 + 'hello' size) equals: result.

	types := method typesOfVariableNamed: 'parameter1'.

	self assert: 1 equals: types size.
	self assert: (types includes: SmallInteger).

	types := method typesOfVariableNamed: 'parameter2'.

	self assert: 1 equals: types size.
	self assert: (types includes: String).

	types := method typesOfVariableNamed: 'localTemp'.

	self assert: 1 equals: types size.
	self assert: (types includes: Fraction).! !

!LiveTypingCodeSimulationTest methodsFor: 'tests' stamp: 'HAW 16/Jul/2019, 10:30:50 pm (UTC)'!
test04KeepReturnTopTypes

	| method types result |

	method := self class>>#returnTop:.
	method initializeTypeInformation.

	ContextPart runSimulated: [ result := self returnTop: 1 ].

	self assert: 1 equals: result.

	types := method returnTypes.

	self assert: 1 equals: types size.
	self assert: (types includes: SmallInteger).

	! !

!LiveTypingCodeSimulationTest methodsFor: 'tests' stamp: 'HAW 16/Jul/2019, 10:32:52 pm (UTC)'!
test05KeepReturnConstantTypes

	| method types result |

	method := self class>>#returnConstant.
	method initializeTypeInformation.

	ContextPart runSimulated: [ result := self returnConstant ].

	types := method returnTypes.

	self assert: 1 equals: types size.
	self assert: (types includes: String).

	"It has to be after getting the types because it changes the return types - Hernan"
	self assert: self returnConstant equals: result.
! !

!LiveTypingCodeSimulationTest methodsFor: 'tests' stamp: 'HAW 16/Jul/2019, 10:34:03 pm (UTC)'!
test06KeepReturnReceiverTypes

	| method types result |

	method := self class>>#returnReceiver.
	method initializeTypeInformation.

	ContextPart runSimulated: [ result := self returnReceiver ].

	self assert: self equals: result.

	types := method returnTypes.

	self assert: 1 equals: types size.
	self assert: (types includes: self class).

	! !

!LiveTypingCodeSimulationTest methodsFor: 'tests' stamp: 'HAW 16/Jul/2019, 10:38:34 pm (UTC)'!
test07KeepReturnFromClosureTypes

	| method types result |

	method := self class>>#returnFromClosure:.
	method initializeTypeInformation.

	ContextPart runSimulated: [ result := self returnFromClosure: 10 ].

	self assert: 10 equals: result.

	types := method returnTypes.

	self assert: 1 equals: types size.
	self assert: (types includes: SmallInteger).

	! !

!LiveTypingCodeSimulationTest methodsFor: 'tests' stamp: 'HAW 16/Jul/2019, 10:59:09 pm (UTC)'!
test08KeepReturnTypeWhenUnwind

	| method types result |

	method := self class>>#returnUnwind:.
	method initializeTypeInformation.

	ContextPart runSimulated: [ result := self returnUnwind: 10 ].

	self assert: 10 equals: result.

	types := method returnTypes.

	self assert: 1 equals: types size.
	self assert: (types includes: SmallInteger).

! !

!LiveTypingCodeSimulationTest methodsFor: 'tests' stamp: 'HAW 16/Jul/2019, 11:24:33 pm (UTC)'!
test09BlockReturnDoesNotAffectMethodReturn

	| method types result |

	method := self class>>#blockReturn.
	method initializeTypeInformation.

	ContextPart runSimulated: [ result := self blockReturn ].

	self assert: 10 equals: result.

	types := method returnTypes.

	self assert: 1 equals: types size.
	self assert: (types includes: SmallInteger).

! !

!LiveTypingCodeSimulationTest methodsFor: 'tests' stamp: 'HAW 17/Jul/2019, 1:23:56 am (UTC)'!
test10KeepTypesOfParametersWhenSendingValueWithArguments

	| method types result |

	method := self class>>#parameter1:parameter2:.
	method initializeTypeInformation.

	ContextPart runSimulated: [ result := method valueWithReceiver: self arguments: { 1. 'hello' }].

	self assert: (1/2 + 1 + 'hello' size) equals: result.

	types := method typesOfVariableNamed: 'parameter1'.

	self assert: 1 equals: types size.
	self assert: (types includes: SmallInteger).

	types := method typesOfVariableNamed: 'parameter2'.

	self assert: 1 equals: types size.
	self assert: (types includes: String).

	types := method typesOfVariableNamed: 'localTemp'.

	self assert: 1 equals: types size.
	self assert: (types includes: Fraction).! !

!LiveTypingCodeSimulationTest methodsFor: 'tests' stamp: 'HAW 17/Jul/2019, 1:52:26 am (UTC)'!
test11BlockWithParametersDoNotAffectMethodParameters

	| method types |

	method := self class>>#blockWithParameter:.
	method initializeTypeInformation.

	ContextPart runSimulated: [ self blockWithParameter: 10].

	types := method typesOfVariableNamed: 'parameter1'.

	self assert: 1 equals: types size.
	self assert: (types includes: SmallInteger).

! !

!LiveTypingCodeSimulationTest methodsFor: 'test support' stamp: 'HAW 16/Jul/2019, 9:42:00 pm (UTC)'!
assignmentToLocalTemporary

	| temporary |

	temporary := 'xx'.

	^temporary ! !

!LiveTypingCodeSimulationTest methodsFor: 'test support' stamp: 'HAW 16/Jul/2019, 9:40:46 pm (UTC)'!
assignmentToRemoteTemporary

	| localTemp remoteTemp |

	localTemp := 1.

	[ remoteTemp := localTemp printString ] value.

	^remoteTemp ! !

!LiveTypingCodeSimulationTest methodsFor: 'test support' stamp: 'HAW 16/Jul/2019, 11:24:45 pm (UTC)'!
blockReturn

	[ 'hello' ] value.

	^10! !

!LiveTypingCodeSimulationTest methodsFor: 'test support' stamp: 'HAW 17/Jul/2019, 1:54:10 am (UTC)'!
blockWithParameter: parameter1

	[ :blockParameter | blockParameter size ] value: 'hello'.

	^parameter1 ! !

!LiveTypingCodeSimulationTest methodsFor: 'test support' stamp: 'HAW 16/Jul/2019, 10:00:59 pm (UTC)'!
parameter1: parameter1 parameter2: parameter2

	| localTemp |

	localTemp := 1/2.

	^localTemp + parameter1 + parameter2 size! !

!LiveTypingCodeSimulationTest methodsFor: 'test support' stamp: 'HAW 16/Jul/2019, 10:33:01 pm (UTC)'!
returnConstant

	^'Hello'! !

!LiveTypingCodeSimulationTest methodsFor: 'test support' stamp: 'HAW 16/Jul/2019, 10:38:43 pm (UTC)'!
returnFromClosure: aValue

	[ ^aValue ] value! !

!LiveTypingCodeSimulationTest methodsFor: 'test support' stamp: 'HAW 16/Jul/2019, 10:34:58 pm (UTC)'!
returnReceiver

	"It does not have to be a quick self return - Hernan"

	1 + 1.

	^self! !

!LiveTypingCodeSimulationTest methodsFor: 'test support' stamp: 'HAW 16/Jul/2019, 10:30:50 pm (UTC)'!
returnTop: aValue

	1 + 1.

	^aValue! !

!LiveTypingCodeSimulationTest methodsFor: 'test support' stamp: 'HAW 16/Jul/2019, 11:02:18 pm (UTC)'!
returnUnwind: aValue

	[ self valueParameter: [ ^aValue] ] ensure: [ 'hello' ] ! !

!LiveTypingCodeSimulationTest methodsFor: 'test support' stamp: 'HAW 16/Jul/2019, 10:58:52 pm (UTC)'!
valueParameter: aBlock

	aBlock value.
	! !

!MethodNotAnnotatingTypesTest methodsFor: 'tests' stamp: 'HAW 27/Mar/2019, 2:00:09 pm (UTC)'!
test01CanSignalItWithAMethod

	self
		should: [ MethodNotAnnotatingTypes signalFor: self class >> thisContext selector ]
		raise: MethodNotAnnotatingTypes
		withExceptionDo: [ :anError |
			self assert: anError method == (self class >> thisContext selector).
			self deny: (anError messageText indexOfSubCollection: (self class >> thisContext selector) classAndSelector startingAt: 1) = 0 ]! !

!MethodNotAnnotatingTypesTest methodsFor: 'tests' stamp: 'HAW 27/Mar/2019, 2:01:29 pm (UTC)'!
test02IsResumable

	| result |

	result := [ 1 + (MethodNotAnnotatingTypes signalFor: self class >> thisContext selector) ]
		on: MethodNotAnnotatingTypes
		do: [ :anError | anError resume: 2 ].

	self assert: 3 equals: result! !

!NotImplementedMethodTest methodsFor: 'tests' stamp: 'HAW 4/Apr/2019, 11:08:39 am (UTC)'!
test01ActualSendersIsEmpty

	self assert: ((NotImplementedMethod class: self class selector: #none) actualSendersOf: self class>>thisContext selector) isEmpty! !

!NotImplementedMethodTest methodsFor: 'tests' stamp: 'HAW 4/Apr/2019, 11:10:52 am (UTC)'!
test02CategoryIsNil

	self assert: (NotImplementedMethod class: self class selector: #none) category isNil! !

!NotImplementedMethodTest methodsFor: 'tests' stamp: 'HAW 22/Jan/2024, 11:58:13 pm (UTC)'!
test03CompiledMethodSignalsError

	| notImplementedMethod |

	notImplementedMethod := NotImplementedMethod class: self class selector: #none.
	self
		should: [ notImplementedMethod compiledMethod ]
		raise: Error
		withMessageText: (Dictionary keyNotFoundErrorDescriptionFor: notImplementedMethod selector)! !

!NotImplementedMethodTest methodsFor: 'tests' stamp: 'HAW 4/Apr/2019, 11:20:50 am (UTC)'!
test04CompiledMethodIfAbsentEvaluatesIfAbsentBlock

	| notImplementedMethod |

	notImplementedMethod := NotImplementedMethod class: self class selector: #none.
	self assert: (notImplementedMethod compiledMethodIfAbsent: [ true ])
	! !

!NotImplementedMethodTest methodsFor: 'tests' stamp: 'HAW 4/Apr/2019, 11:21:57 am (UTC)'!
test05doesOnlySurelySendReturnsFalse

	self deny: ((NotImplementedMethod class: self class selector: #none) doesOnlySurelySend: self class>>thisContext selector)
	! !

!NotImplementedMethodTest methodsFor: 'tests' stamp: 'HAW 4/Apr/2019, 11:33:25 am (UTC)'!
test06dynamicTypingAutoCompleterDocumentationReturnsEmptyText

	self assert: (NotImplementedMethod class: self class selector: #none) dynamicTypingAutoCompleterDocumentation isEmpty! !

!NotImplementedMethodTest methodsFor: 'tests' stamp: 'HAW 4/Apr/2019, 11:29:39 am (UTC)'!
test07IsNotValid

	self deny: (NotImplementedMethod class: self class selector: #none) isValid! !

!NotImplementedMethodTest methodsFor: 'tests' stamp: 'HAW 4/Apr/2019, 11:33:03 am (UTC)'!
test08liveTypingAutoCompleterDocumentationReturnsEmptyText

	self assert: (NotImplementedMethod class: self class selector: #none) liveTypingAutoCompleterDocumentation isEmpty! !

!NotImplementedMethodTest methodsFor: 'tests' stamp: 'HAW 4/Apr/2019, 11:34:50 am (UTC)'!
test09rangesOASentSelectorWhenSendToReceiverTypesIsEmpty

	self assert: ((NotImplementedMethod class: self class selector: #none) rangesOf: #size whenSendTo: { OrderedCollection })
 isEmpty! !

!NotImplementedMethodTest methodsFor: 'tests' stamp: 'HAW 22/Jan/2024, 11:58:57 pm (UTC)'!
test10FailsWhenAsItsSourceCode

	| notImplementedMethod |

	notImplementedMethod := NotImplementedMethod class: self class selector: #none.
	self
		should: [ notImplementedMethod sourceCode ]
		raise: Error
		withMessageText: (Dictionary keyNotFoundErrorDescriptionFor: notImplementedMethod selector)! !

!NotImplementedMethodTest methodsFor: 'tests' stamp: 'HAW 19/Aug/2021, 6:45:29 pm (UTC)'!
test11StringVersionStartsWithNotImplemented

	self assert: ((NotImplementedMethod class: self class selector: #none) stringVersion beginsWith: '[', NotImplementedMethod notImplementedStringVersionHeader)
	! !

!NotImplementedMethodTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 10:37:00 pm (UTC)'!
test12ReturnLiveTypeIsTheLiveTypeOfNoClasses

	self assert: (NotImplementedMethod class: self class selector: #none) returnLiveType printString equals: '<?>'! !

!NotImplementedMethodTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 6:42:55 pm (UTC)'!
test13TypeInfoOfVariableNamedIfAbsentEvaluatesIfAbsentBlock

	| notImplementedMethod |

	notImplementedMethod := NotImplementedMethod class: self class selector: #none.

	self assert: (notImplementedMethod typeInfoOfVariableNamed: 'aVariable' ifAbsent: [ true ])! !

!ParseNodeLiveTypeTest methodsFor: 'test data' stamp: 'HAW 17/Dec/2026, 10:23:51 pm (UTC)'!
returnClassOfSelf

	^self class! !

!ParseNodeLiveTypeTest methodsFor: 'test data' stamp: 'HAW 17/Dec/2026, 9:09:41 pm (UTC)'!
returnInstanceVariable

	^storedObject! !

!ParseNodeLiveTypeTest methodsFor: 'test data' stamp: 'HAW 17/Dec/2026, 9:09:07 pm (UTC)'!
returnLiteral

	^3! !

!ParseNodeLiveTypeTest methodsFor: 'test data' stamp: 'HAW 17/Dec/2026, 9:10:07 pm (UTC)'!
returnMessageSend

	^self returnOne! !

!ParseNodeLiveTypeTest methodsFor: 'test data' stamp: 'HAW 17/Dec/2026, 9:10:37 pm (UTC)'!
returnMessageSendNobodyImplements

	^3 messageNobodyImplements! !

!ParseNodeLiveTypeTest methodsFor: 'test data' stamp: 'HAW 17/Dec/2026, 9:10:20 pm (UTC)'!
returnMessageSendTo: anObject

	^anObject implementedOnAll: 1! !

!ParseNodeLiveTypeTest methodsFor: 'test data' stamp: 'HAW 17/Dec/2026, 10:24:02 pm (UTC)'!
returnNewInstanceOfClassOfSelf

	^self class new! !

!ParseNodeLiveTypeTest methodsFor: 'test data' stamp: 'HAW 17/Dec/2026, 9:09:58 pm (UTC)'!
returnNil

	^nil! !

!ParseNodeLiveTypeTest methodsFor: 'test data' stamp: 'HAW 17/Dec/2026, 9:10:07 pm (UTC)'!
returnOne

	^1! !

!ParseNodeLiveTypeTest methodsFor: 'test data' stamp: 'HAW 17/Dec/2026, 9:09:49 pm (UTC)'!
returnSelf

	^self! !

!ParseNodeLiveTypeTest methodsFor: 'test data' stamp: 'HAW 17/Dec/2026, 9:09:30 pm (UTC)'!
returnTemporaryHolding: anObject

	| temporary |

	temporary := anObject.

	^temporary! !

!ParseNodeLiveTypeTest methodsFor: 'live types' stamp: 'HAW 17/Dec/2026, 9:10:37 pm (UTC)'!
liveTypeOfTheExpressionReturnedBy: aSelector

	^self liveTypeOfTheExpressionReturnedBy: aSelector addingIncompleteTypeInfoTo: Set new! !

!ParseNodeLiveTypeTest methodsFor: 'live types' stamp: 'HAW 17/Dec/2026, 9:10:37 pm (UTC)'!
liveTypeOfTheExpressionReturnedBy: aSelector addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	| method |

	method := self class >> aSelector.

	^method methodNode block statements last expr liveTypeIn: method addingIncompleteTypeInfoTo: incompleteTypeInfoReasons! !

!ParseNodeLiveTypeTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 9:09:08 pm (UTC)'!
test01LiveTypeOfALiteralNodeIsTheOneOfItsClass

	self
		assert: (self liveTypeOfTheExpressionReturnedBy: #returnLiteral)
		equals: (LiveType for: {SmallInteger})! !

!ParseNodeLiveTypeTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 9:09:30 pm (UTC)'!
test02LiveTypeOfATemporaryNodeIsTheOneOfAllTheClassesItHeld

	(self class >> #returnTemporaryHolding:) initializeTypeInformation.
	self returnTemporaryHolding: 1.
	self returnTemporaryHolding: 'hello'.

	self
		assert: (self liveTypeOfTheExpressionReturnedBy: #returnTemporaryHolding:)
		equals: (LiveType for: {SmallInteger. String})! !

!ParseNodeLiveTypeTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 9:09:41 pm (UTC)'!
test03LiveTypeOfAnInstanceVariableNodeIsTheOneOfTheVariableInTheClass

	self class initializeInstanceVariablesRawTypes.
	storedObject := 1.

	self
		assert: (self liveTypeOfTheExpressionReturnedBy: #returnInstanceVariable)
		equals: (LiveType for: {SmallInteger})! !

!ParseNodeLiveTypeTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 9:09:49 pm (UTC)'!
test04LiveTypeOfSelfIsTheOneOfTheClassOfTheMethod

	self
		assert: (self liveTypeOfTheExpressionReturnedBy: #returnSelf)
		equals: (LiveType for: {self class})! !

!ParseNodeLiveTypeTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 9:09:58 pm (UTC)'!
test05LiveTypeOfNilIsTheNilOne

	self
		assert: (self liveTypeOfTheExpressionReturnedBy: #returnNil)
		equals: (LiveType for: {UndefinedObject})! !

!ParseNodeLiveTypeTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 9:10:07 pm (UTC)'!
test06LiveTypeOfAMessageSendIsTheOneOfWhatItsMethodReturned

	self
		assert: (self liveTypeOfTheExpressionReturnedBy: #returnMessageSend)
		equals: (LiveType for: {SmallInteger})! !

!ParseNodeLiveTypeTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 9:10:20 pm (UTC)'!
test07LiveTypeOfAMessageSendToManyClassesIsASingleOneForAllTheyReturned

	(self class >> #returnMessageSendTo:) initializeTypeInformation.
	self returnMessageSendTo: TypeInfoSibling1TestClass new.
	self returnMessageSendTo: TypeInfoSibling2TestClass new.

	self
		assert: (self liveTypeOfTheExpressionReturnedBy: #returnMessageSendTo:)
		equals: (LiveType for: {SmallInteger. Fraction})! !

!ParseNodeLiveTypeTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 9:10:37 pm (UTC)'!
test08LiveTypeOfAMessageSendNobodyImplementsIsTheEmptyOneAndAddsTheReason

	| incompleteTypeInfoReasons liveType missingMethod |

	incompleteTypeInfoReasons := Set new.
	missingMethod := MethodReference class: SmallInteger selector: #messageNobodyImplements.

	liveType := self
		liveTypeOfTheExpressionReturnedBy: #returnMessageSendNobodyImplements
		addingIncompleteTypeInfoTo: incompleteTypeInfoReasons.

	self assert: liveType equals: (LiveType for: #()).
	self
		assert: incompleteTypeInfoReasons
		equals: (Set with: (IncompleteTypeInfoError dueToMissingImplementationOf: missingMethod))! !

!ParseNodeLiveTypeTest methodsFor: 'tests' stamp: 'HAW 18/Dec/2026, 7:23:09 pm (UTC)'!
test09LiveTypeOfAMethodNodeIsTheReturnLiveTypeOfTheMethod

	| method |

	method := self class >> #returnSelf.

	self
		assert: (method methodNode liveTypeIn: method addingIncompleteTypeInfoTo: Set new)
		equals: (LiveType for: {SelfType new})! !

!ParseNodeLiveTypeTest methodsFor: 'tests' stamp: 'HAW 18/Dec/2026, 7:23:09 pm (UTC)'!
test10LiveTypeOfAReturnNodeIsTheReturnLiveTypeOfTheMethod

	| method returnNode |

	method := self class >> #returnSelf.
	returnNode := method methodNode block statements last.

	self
		assert: (returnNode liveTypeIn: method addingIncompleteTypeInfoTo: Set new)
		equals: (LiveType for: {SelfType new})! !

!ParseNodeLiveTypeTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 10:23:51 pm (UTC)'!
test11LiveTypeOfTheClassMessageSendIsTheOneOfTheClassOfTheReceiver

	self
		assert: (self liveTypeOfTheExpressionReturnedBy: #returnClassOfSelf)
		equals: (LiveType for: {self class class})! !

!ParseNodeLiveTypeTest methodsFor: 'tests' stamp: 'HAW 17/Dec/2026, 10:24:02 pm (UTC)'!
test12LiveTypeOfTheNewMessageSendIsTheOneOfTheClassThatReceivesIt

	self
		assert: (self liveTypeOfTheExpressionReturnedBy: #returnNewInstanceOfClassOfSelf)
		equals: (LiveType for: {self class})! !

!ParseNodeTypesDisplayTest methodsFor: 'test data' stamp: 'HAW 19/Dec/2026, 6:44:02 pm (UTC)'!
methodNodeOfAMethodThatIsNotImplemented

	^self class methodNodeFor: 'methodThatIsNotImplementedWith: anObject

	^anObject'! !

!ParseNodeTypesDisplayTest methodsFor: 'test data' stamp: 'HAW 19/Dec/2026, 12:44:35 pm (UTC)'!
returnLiteral

	^3! !

!ParseNodeTypesDisplayTest methodsFor: 'test data' stamp: 'HAW 19/Dec/2026, 12:47:43 pm (UTC)'!
returnMessageSendTo: anObject

	^anObject implementedOnAll: 1! !

!ParseNodeTypesDisplayTest methodsFor: 'test data' stamp: 'HAW 19/Dec/2026, 4:14:05 pm (UTC)'!
returnSelf

	^self! !

!ParseNodeTypesDisplayTest methodsFor: 'test data' stamp: 'HAW 19/Dec/2026, 12:45:27 pm (UTC)'!
returnTemporaryHolding: anObject

	| temporary |

	temporary := anObject.

	^temporary! !

!ParseNodeTypesDisplayTest methodsFor: 'test data' stamp: 'HAW 19/Dec/2026, 6:49:55 pm (UTC)'!
returnValueKnownWhenCompiling

	^`3`! !

!ParseNodeTypesDisplayTest methodsFor: 'menus' stamp: 'HAW 19/Dec/2026, 4:25:02 pm (UTC)'!
displayOf: aParseNode in: aMethodNode

	^(ParseNodeTypesDisplay of: aParseNode in: aMethodNode definedAt: self class) calculateLiveType; yourself! !

!ParseNodeTypesDisplayTest methodsFor: 'menus' stamp: 'HAW 19/Dec/2026, 4:15:41 pm (UTC)'!
displayOfATemporaryThatHeld: aCollectionOfObjects

	(self class >> #returnTemporaryHolding:) initializeTypeInformation.
	aCollectionOfObjects do: [ :anObject | self returnTemporaryHolding: anObject ].

	^self displayOfTheExpressionReturnedBy: #returnTemporaryHolding:! !

!ParseNodeTypesDisplayTest methodsFor: 'menus' stamp: 'HAW 19/Dec/2026, 4:15:41 pm (UTC)'!
displayOfTheExpressionReturnedBy: aSelector

	| methodNode |

	methodNode := (self class >> aSelector) methodNode.

	^self displayOf: methodNode block statements last expr in: methodNode! !

!ParseNodeTypesDisplayTest methodsFor: 'menus' stamp: 'HAW 19/Dec/2026, 4:15:41 pm (UTC)'!
labelsOfTheMenuFor: aParseNode in: aMethodNode

	^(self displayOf: aParseNode in: aMethodNode) labels! !

!ParseNodeTypesDisplayTest methodsFor: 'menus' stamp: 'HAW 19/Dec/2026, 4:15:41 pm (UTC)'!
labelsOfTheMenuForATemporaryThatHeld: aCollectionOfObjects

	^(self displayOfATemporaryThatHeld: aCollectionOfObjects) labels! !

!ParseNodeTypesDisplayTest methodsFor: 'menus' stamp: 'HAW 19/Dec/2026, 4:15:41 pm (UTC)'!
labelsOfTheMenuForTheExpressionReturnedBy: aSelector

	^(self displayOfTheExpressionReturnedBy: aSelector) labels! !

!ParseNodeTypesDisplayTest methodsFor: 'menus' stamp: 'HAW 19/Dec/2026, 4:14:06 pm (UTC)'!
labelsOfTheMenuForTheMethod: aSelector

	| methodNode |

	methodNode := (self class >> aSelector) methodNode.

	^self labelsOfTheMenuFor: methodNode in: methodNode! !

!ParseNodeTypesDisplayTest methodsFor: 'menus' stamp: 'HAW 19/Dec/2026, 12:45:38 pm (UTC)'!
labelsToChangeTheTypes

	^#('Add type ...' 'Remove type ...' 'Remove all types')! !

!ParseNodeTypesDisplayTest methodsFor: 'menus' stamp: 'HAW 19/Dec/2026, 4:20:41 pm (UTC)'!
selectorsSmallIntegerAndStringUnderstandBelowObject

	^(SmallInteger allSelectorsBelowObject intersection: String allSelectorsBelowObject) sorted! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 12:44:35 pm (UTC)'!
test01MenuOfANodeThatHeldOneClassHasThatClassOnly

	self assert: (self labelsOfTheMenuForTheExpressionReturnedBy: #returnLiteral) equals: #('SmallInteger')! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 12:45:38 pm (UTC)'!
test02MenuOfANodeThatHeldRelatedClassesHasTheirCommonSuperclassBeforeThem

	self
		assert: (self labelsOfTheMenuForATemporaryThatHeld: {1. 1/2})
		equals: #('Number' 'Fraction' 'SmallInteger'), self labelsToChangeTheTypes! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 12:46:12 pm (UTC)'!
test03MenuOfANodeThatHeldUnrelatedClassesHasTheCommonSelectorsOptionBeforeThem

	self
		assert: (self labelsOfTheMenuForATemporaryThatHeld: {1. 'hello'})
		equals: #('Common selectors previous to Object' 'SmallInteger' 'String'), self labelsToChangeTheTypes! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 12:46:41 pm (UTC)'!
test04MenuOfANodeThatHeldOneClassAndNilHasTheClassAndThatItCanBeNil

	self
		assert: (self labelsOfTheMenuForATemporaryThatHeld: {1. nil})
		equals: #('SmallInteger' 'Can be nil'), self labelsToChangeTheTypes! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 12:47:07 pm (UTC)'!
test05MenuOfANodeThatHeldOnlyNilHasTheClassOfNil

	self
		assert: (self labelsOfTheMenuForATemporaryThatHeld: {nil})
		equals: #('UndefinedObject'), self labelsToChangeTheTypes! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 12:47:43 pm (UTC)'!
test06MenuOfANodeWithIncompleteTypesHasTheReasonAtTheEnd

	| method reason |

	method := self class >> #returnMessageSendTo:.
	method initializeTypeInformation.
	self returnMessageSendTo: TypeInfoSibling1TestClass new.
	(method typeInfoOfVariableNamed: 'anObject') addType: SmallInteger.
	reason := IncompleteTypeInfoError dueToMissingImplementationOf: (MethodReference class: SmallInteger selector: #implementedOnAll:).

	self
		assert: (self labelsOfTheMenuForTheExpressionReturnedBy: #returnMessageSendTo:) last
		equals: reason reasonDescription! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 12:48:08 pm (UTC)'!
test07MenuOfAnInstanceVariableThatHeldRelatedClassesHasTheirCommonSuperclassBeforeThem

	| display |

	self class initializeInstanceVariablesRawTypes.
	storedObject := 1.
	storedObject := 1/2.
	display := InstanceVariableTypesDisplay typeInfo: (self class typeInfoOfInstanceVariableNamed: 'storedObject').

	self assert: display labels equals: #('Number' 'Fraction' 'SmallInteger'), self labelsToChangeTheTypes! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 4:14:06 pm (UTC)'!
test08MenuOfAMethodThatReturnsSelfHasSelf

	self
		assert: (self labelsOfTheMenuForTheMethod: #returnSelf)
		equals: #('self'), self labelsToChangeTheTypes! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 4:14:38 pm (UTC)'!
test09MenuOfANodeThatHeldRelatedClassesAndNilHasTheirCommonSuperclassAndThatItCanBeNil

	self
		assert: (self labelsOfTheMenuForATemporaryThatHeld: {1. 1/2. nil})
		equals: #('Number' 'Fraction' 'SmallInteger' 'Can be nil'), self labelsToChangeTheTypes! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 4:20:41 pm (UTC)'!
test10CommonSelectorsOfANodeThatHeldUnrelatedClassesAreTheOnesTheyAllUnderstandBelowObject

	self
		assert: (self displayOfATemporaryThatHeld: {1. 'hello'}) commonSelectors
		equals: self selectorsSmallIntegerAndStringUnderstandBelowObject! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 4:20:41 pm (UTC)'!
test11CommonSelectorsOfANodeThatHeldUnrelatedClassesAndNilIgnoreNil

	self
		assert: (self displayOfATemporaryThatHeld: {1. 'hello'. nil}) commonSelectors
		equals: self selectorsSmallIntegerAndStringUnderstandBelowObject! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 4:27:16 pm (UTC)'!
test12MenuOfATypeWithMoreThanTwentyClassesHasTwentyOfThemAndHowManyMoreThereAre

	| classes namesOfClasses display |

	classes := {Collection}, (Collection allSubclasses asArray first: 22).
	namesOfClasses := (classes collect: [ :aClass | aClass name asString ]) sorted.
	display := InstanceVariableTypesDisplay typeInfo: (InstanceVariableTypeInfo of: 'storedObject' in: self class are: classes).

	self
		assert: display labels
		equals: #('Collection'), (namesOfClasses first: 20), #('... 3 more'), self labelsToChangeTheTypes! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 6:36:12 pm (UTC)'!
test13MenuOfANodeWithoutTypesSaysThereIsNoTypeInfo

	(self class >> #returnMessageSendTo:) initializeTypeInformation.

	self
		assert: (self labelsOfTheMenuForTheExpressionReturnedBy: #returnMessageSendTo:)
		equals: #('There is no type info')! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 6:37:18 pm (UTC)'!
test14MenuOfATemporaryThatHeldNothingOffersToAddATypeButNotToRemoveTypes

	self
		assert: (self labelsOfTheMenuForATemporaryThatHeld: #())
		equals: #('There is no type info' 'Add type ...')! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 6:39:47 pm (UTC)'!
test15MenuOfAnInstanceVariableThatHeldNothingOffersToAddATypeButNotToRemoveTypes

	| display |

	self class initializeInstanceVariablesRawTypes.
	display := InstanceVariableTypesDisplay typeInfo: (self class typeInfoOfInstanceVariableNamed: 'storedObject').

	self assert: display labels equals: #('There is no type info' 'Add type ...')! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 6:40:22 pm (UTC)'!
test16MenuOfTheDeclarationOfTheTemporariesSaysThereIsNoTypeInfo

	| methodNode |

	methodNode := (self class >> #returnTemporaryHolding:) methodNode.

	self
		assert: (self labelsOfTheMenuFor: methodNode temporariesDeclaration in: methodNode)
		equals: #('There is no type info')! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 6:41:45 pm (UTC)'!
test17MenuOfTheDeclarationOfATemporaryIsTheOneOfTheTemporary

	| methodNode |

	(self class >> #returnTemporaryHolding:) initializeTypeInformation.
	self returnTemporaryHolding: 1.
	methodNode := (self class >> #returnTemporaryHolding:) methodNode.

	self
		assert: (self labelsOfTheMenuFor: methodNode temporariesDeclaration temporaryDeclarationNodes first in: methodNode)
		equals: #('SmallInteger'), self labelsToChangeTheTypes! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 6:44:02 pm (UTC)'!
test18MenuOfAParameterOfAMethodThatIsNotImplementedSaysThereIsNoTypeInfo

	| methodNode |

	methodNode := self methodNodeOfAMethodThatIsNotImplemented.

	self
		assert: (self labelsOfTheMenuFor: methodNode block statements last expr in: methodNode)
		equals: #('There is no type info')! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 6:46:30 pm (UTC)'!
test19MenuOfAMethodThatIsNotImplementedSaysThereIsNoTypeInfo

	| methodNode |

	methodNode := self methodNodeOfAMethodThatIsNotImplemented.

	self assert: (self labelsOfTheMenuFor: methodNode in: methodNode) equals: #('There is no type info')! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 6:47:36 pm (UTC)'!
test20MenuOfAReturnOfAMethodThatIsNotImplementedSaysThereIsNoTypeInfo

	| methodNode |

	methodNode := self methodNodeOfAMethodThatIsNotImplemented.

	self
		assert: (self labelsOfTheMenuFor: methodNode block statements last in: methodNode)
		equals: #('There is no type info')! !

!ParseNodeTypesDisplayTest methodsFor: 'tests' stamp: 'HAW 19/Dec/2026, 6:49:55 pm (UTC)'!
test21MenuOfAValueKnownWhenCompilingHasItsClassOnly

	self
		assert: (self labelsOfTheMenuForTheExpressionReturnedBy: #returnValueKnownWhenCompiling)
		equals: #('SmallInteger')! !

!PossibleSenderTest methodsFor: 'tests' stamp: 'HAW 19/Aug/2021, 6:45:51 pm (UTC)'!
test01StringVersionBeginsWithPossible

	self assert:
		((PossibleSender in: self class>>thisContext selector withPossibleMessageSends: #()) stringVersion
		beginsWith: '[', PossibleSender possibleSenderStringVersionHeader)! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 16/Oct/2018, 1:48:38 am (UTC)'!
test01IsEmptyWhenAllTypesAreNil

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 10).

	self assert: 0 equals: variableTypeInfo typesSize.
	self assert: variableTypeInfo isTypesEmpty ! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 16/Oct/2018, 1:48:38 am (UTC)'!
test02StoresAddedTypes

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 10).

	variableTypeInfo addType: self class.

	self assert: 1 equals: variableTypeInfo typesSize.
	self deny: variableTypeInfo isTypesEmpty.
	self assert: (variableTypeInfo typesIncludes: self class).! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 16/Oct/2018, 1:45:15 am (UTC)'!
test03StoresSameTypeOnce

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 10).

	variableTypeInfo addType: self class.
	variableTypeInfo addType: self class.

	self assert: 1 equals: variableTypeInfo typesSize.
	self assert: (variableTypeInfo typesIncludes: self class).! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 16/Oct/2018, 1:45:15 am (UTC)'!
test04StoresMoreThanOneTypeCorrectly

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 10).

	variableTypeInfo addType: self class.
	variableTypeInfo addType: 1 class.

	self assert: 2 equals: variableTypeInfo typesSize.
	self assert: (variableTypeInfo typesIncludes: self class).
	self assert: (variableTypeInfo typesIncludes: 1 class).! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 6/Dec/2018, 11:23:21 pm (UTC)'!
test05DoesNotStoreTypesWhenContainerIsNil

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: nil.

	variableTypeInfo addType: self class ifFull: [].

	self assert: variableTypeInfo isTypesEmpty.
	self assert: 0 equals: variableTypeInfo typesSize.
	self deny: (variableTypeInfo typesIncludes: self class)! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 9:35:33 pm (UTC)'!
test06CommonSupertypeOfSiblingsClassesReturnsRightSuperclass

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 10).

	variableTypeInfo addType: 1 class.
	variableTypeInfo addType: 2.0 class.

	self assert: Number equals: variableTypeInfo commonSupertype.! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 9:35:33 pm (UTC)'!
test07CommonSupertypeOnSameHierarchyIsMostTopClass

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 10).

	variableTypeInfo addType: 'hello' class.
	variableTypeInfo addType: #hello class.

	self assert: String equals: variableTypeInfo commonSupertype.! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 9:35:33 pm (UTC)'!
test08CommonSupertypeOnSameHierarchyIsNotAffectedByAddingOrder

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 10).

	variableTypeInfo addType: #hello class.
	variableTypeInfo addType: 'hello' class.

	self assert: String equals: variableTypeInfo commonSupertype.! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 9:35:33 pm (UTC)'!
test09ObjectIsCommonSupertypeWhenClassesAreNotSiblings

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 10).

	variableTypeInfo addType: 'hello' class.
	variableTypeInfo addType: 1 class.

	self assert: Object equals: variableTypeInfo commonSupertype.! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 8:40:57 pm (UTC)'!
test10ProtoObjectIsCommonSupertypeWhenThereAreNoTypesStored

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 10).

	self assert: ProtoObject equals: variableTypeInfo commonSupertype.! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 8:40:57 pm (UTC)'!
test11ProtoObjectIsCommonSupertypeWhenCointainerIsNil

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: nil.

	self assert: ProtoObject equals: variableTypeInfo commonSupertype.! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 8:40:57 pm (UTC)'!
test12CommonSupertypeIfNoTypesReturnsAlternativeClosureValueWhenIsEmpty

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 10).

	self assert: Array equals: (variableTypeInfo commonSupertypeIfNoTypes: [ Array ]).! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 8:40:57 pm (UTC)'!
test13CommonSupertypeIfNoTypesReturnsAlternativeClosureValueWhenContainerIsNil

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: nil.

	self assert: Array equals: (variableTypeInfo commonSupertypeIfNoTypes: [ Array ]).! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 16/Oct/2018, 1:45:15 am (UTC)'!
test14UndefinedObjectIsNotConsideredWhenLookingForCommonSupertype

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 10).

	variableTypeInfo addType: 'hello' class.
	variableTypeInfo addType: nil class.

	self assert: String equals: variableTypeInfo commonSupertype.
	self assert: (variableTypeInfo typesIncludes: nil class)! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 20/Oct/2018, 11:36:57 pm (UTC)'!
test15StoresTypesIsTrueWhenContainerIsNotNil

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 10).

	self assert: variableTypeInfo doesStoreTypes ! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 20/Oct/2018, 11:36:57 pm (UTC)'!
test16StoresTypesIsFalseWhenContainerIsNil

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: nil.

	self deny: variableTypeInfo doesStoreTypes ! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 6/Dec/2018, 11:24:07 pm (UTC)'!
test17IsMegamorphicWhenContainerIsFull

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: 1 class.
	variableTypeInfo addType: 1.0 class.

	self assert: variableTypeInfo isMegamorphic ! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 8:40:57 pm (UTC)'!
test18IsNotMegamorphicWhenContainerIsNotFull

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	self deny: variableTypeInfo isMegamorphic ! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 9:35:33 pm (UTC)'!
test19CommonSelectorsPreviousToSameOnlyTypeIsEmpty

	| variableTypeInfo commonSelectors |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: Magnitude.

	commonSelectors := variableTypeInfo commonSelectorsPreviousTo: Magnitude.

	self assert: commonSelectors isEmpty! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 16/Oct/2018, 1:45:42 am (UTC)'!
test20CommonSelectorsPreviousToSuperclassOfOnlyAddedTypeAreAddedTypeSelectors

	| variableTypeInfo commonSelectors expectedSelectors |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: Magnitude.

	commonSelectors := variableTypeInfo commonSelectorsPreviousTo: Magnitude superclass.
	expectedSelectors := Magnitude selectors.

	self assert: expectedSelectors size equals: commonSelectors size.
	self assert: (commonSelectors allSatisfy: [ :aSelector | expectedSelectors includes: aSelector])! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 9:35:33 pm (UTC)'!
test21CommonSelectorsPreviousToSuperclassSuperclassOfOnlyAddedTypeAreAddedTypeUpToSuperclassSelectors

	| variableTypeInfo commonSelectors expectedSelectors |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: Magnitude.

	commonSelectors := variableTypeInfo commonSelectorsPreviousTo: Magnitude superclass superclass.
	expectedSelectors := (Magnitude selectors union: Magnitude superclass selectors) asSet.

	self assert: expectedSelectors size equals: commonSelectors size.
	self assert: (commonSelectors allSatisfy: [ :aSelector | expectedSelectors includes: aSelector])! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 9:35:33 pm (UTC)'!
test22CommonSelectorsPreviousToInvalidSuperclassRaisesError

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: Magnitude.

	self
		should: [ variableTypeInfo commonSelectorsPreviousTo: Collection ]
		raise: Error - MessageNotUnderstood
		withMessageText: (VariableTypeInfo errorDescriptionFor: Collection isNotInSuperclassesOf: Magnitude) ! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 9:35:33 pm (UTC)'!
test23CommonSelectorsPreviousToSuperclassOfSiblingTypesAreSiblingsCommonSelectors

	| variableTypeInfo commonSelectors expectedSelectors |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: Magnitude.
	variableTypeInfo addType: Collection.

	commonSelectors := variableTypeInfo commonSelectorsPreviousTo: Object.
	expectedSelectors := Magnitude selectors intersection: Collection selectors.

	self assert: expectedSelectors size equals: commonSelectors size.
	self assert: (commonSelectors allSatisfy: [ :aSelector | expectedSelectors includes: aSelector])! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 9:35:33 pm (UTC)'!
test24CommonSelectorsPreviousToOnSameHierarchyReturnsCommonSuperclassesSelectors

	| variableTypeInfo commonSelectors expectedSelectors |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: String.
	variableTypeInfo addType: Symbol.

	commonSelectors := variableTypeInfo commonSelectorsPreviousTo: String superclass.
	expectedSelectors :=  String selectors.

	self assert: expectedSelectors size equals: commonSelectors size.
	self assert: (commonSelectors allSatisfy: [ :aSelector | expectedSelectors includes: aSelector])! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 9:35:33 pm (UTC)'!
test25CommonSelectorsPreviousToAddedSSupertypeOnSameHierarchyIsEmpty

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: String.
	variableTypeInfo addType: Symbol.

	self assert: (variableTypeInfo commonSelectorsPreviousTo: String) isEmpty! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 8:40:57 pm (UTC)'!
test26CommonSelectorsPreviousToWhenNotStoringTypesIsEmpty

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: nil.

	self assert: (variableTypeInfo commonSelectorsPreviousTo: String) isEmpty! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 9:35:33 pm (UTC)'!
test27CommonSelectorsPreviousToIfInvalidSupertypeEvaluatesInvalidBlock

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: Magnitude.

	self assert: Magnitude equals: (variableTypeInfo commonSelectorsPreviousTo: Collection ifInvalidSupertype: [ :aStartingClass | aStartingClass ])
		! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 9:35:33 pm (UTC)'!
test28CommonSelectorsPreviousToIfInvalidSupertypeWithManyTypesEvaluatesInvalidBlock

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 3).

	variableTypeInfo addType: Array.
	variableTypeInfo addType: Magnitude.
	variableTypeInfo addType: OrderedCollection.

	self assert: Magnitude equals: (variableTypeInfo commonSelectorsPreviousTo: Collection ifInvalidSupertype: [ :aStartingClass | aStartingClass ])
		! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 15/Oct/2018, 9:35:33 pm (UTC)'!
test29CommonSelectosGoesUpToIncludingProtoObject

	| variableTypeInfo commonSelectors expectedSelectors |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: Magnitude.
	variableTypeInfo addType: Collection.

	commonSelectors := variableTypeInfo commonSelectors.
	expectedSelectors := Magnitude allSelectors intersection: Collection allSelectors.

	self assert: expectedSelectors size equals: commonSelectors size.
	self assert: (commonSelectors allSatisfy: [ :aSelector | expectedSelectors includes: aSelector])! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 3/Dec/2018, 3:47:14 pm (UTC)'!
test30CommonSupertypeIfGenericEvaluatesIfGenericBlockForObject

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: 1 class.
	variableTypeInfo addType: $a class.

	variableTypeInfo commonSupertypeIfGeneric: [ :aGenericSupertype | ^ self assert: aGenericSupertype equals: Object ].
	self fail.! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 3/Dec/2018, 3:49:03 pm (UTC)'!
test31CommonSupertypeIfGenericEvaluatesIfGenericBlockForProtoObject

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: Object.
	variableTypeInfo addType: MessageCatcher .

	variableTypeInfo commonSupertypeIfGeneric: [ :aGenericSupertype | ^ self assert: aGenericSupertype equals: ProtoObject ].
	self fail.! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 3/Dec/2018, 3:55:14 pm (UTC)'!
test32WithCommonSupertypeDoIfGenericEvaluatesDoBlockWhenNoGenericSupertype

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: 1 class.
	variableTypeInfo addType: 1.0 class .

	variableTypeInfo
		withCommonSupertypeDo: [ :commonSupertype | self assert: commonSupertype equals: Number ]
		ifGeneric: [ :aGenericSupertype | self fail ]! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 3/Dec/2018, 3:55:10 pm (UTC)'!
test33WithCommonSupertypeDoIfGenericEvaluatesGenericBlockWhenGenericSupertype

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: 1 class.
	variableTypeInfo addType: $a class .

	variableTypeInfo
		withCommonSupertypeDo: [ :commonSupertype | self fail ]
		ifGeneric: [ :aGenericSupertype | self assert: aGenericSupertype equals: Object ]! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 6/Dec/2018, 11:25:48 pm (UTC)'!
test34AddingATypeWhenNoMoreSpaceEvaluatesIsFullBlock

	| variableTypeInfo full |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).
	full := false.

	variableTypeInfo addType: 1 class ifFull: [ self fail ].
	variableTypeInfo addType: 1.0 class ifFull: [ self fail ].
	variableTypeInfo addType: 'hello' class ifFull: [ full := true ].

	self assert: full! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 6/Dec/2018, 11:27:57 pm (UTC)'!
test35TypeIsNotMoreInTypesWhenRemoved

	| variableTypeInfo  |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 3).

	variableTypeInfo addType: 1 class.
	variableTypeInfo addType: 1.0 class.

	variableTypeInfo removeType: 1 class.

	self assert: variableTypeInfo typesSize equals: 1.
	self assert: (variableTypeInfo typesIncludes: 1.0 class).
	self deny: (variableTypeInfo typesIncludes: 1 class).
	! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 6/Dec/2018, 11:28:58 pm (UTC)'!
test36RemovingTypeWhenTypesIsEmptyEvaluatesIfAbsent

	| variableTypeInfo  |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 3).

	variableTypeInfo removeType: 1 class ifAbsent: [ ^self ].

	self fail.! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 6/Dec/2018, 11:29:56 pm (UTC)'!
test37RemovingNotIncludedTypeEvaluatesIfAbsent

	| variableTypeInfo  |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 3).

	variableTypeInfo addType: 1.0 class.
	variableTypeInfo removeType: 1 class ifAbsent: [ ^self ].

	self fail.! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 6/Dec/2018, 11:31:51 pm (UTC)'!
test38RemovingLastAddedTypeWorksAsExpected

	| variableTypeInfo  |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: 1 class.
	variableTypeInfo addType: 1.0 class.
	variableTypeInfo removeType: 1.0 class ifAbsent: [ self fail ].

	self assert: variableTypeInfo typesSize equals: 1.
	variableTypeInfo addType: 'hello' class.
	self assert: variableTypeInfo typesSize equals: 2.
	self assert: (variableTypeInfo typesIncludes: 1 class).
	self assert: (variableTypeInfo typesIncludes: 'hello' class).

	! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 6/Dec/2018, 11:33:47 pm (UTC)'!
test39RemoveTypeSignalExceptionWhenTypeNotFound

	| variableTypeInfo  |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: 1 class.

	self
		should: [ variableTypeInfo removeType: 1.0 class ]
		raise: Error
		withExceptionDo: [:anError |
			self assert: anError messageText equals: VariableTypeInfo typeNotFoundErrorDescription.
			self assert: variableTypeInfo typesSize equals: 1.
			self assert: (variableTypeInfo typesIncludes: 1 class) ]

	! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 6/Dec/2018, 11:35:29 pm (UTC)'!
test40TypesDoEvaluatesBlockOnEachType

	| variableTypeInfo types |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 3).
	types := OrderedCollection new.

	variableTypeInfo addType: 1 class.
	variableTypeInfo addType: 1.0 class.

	variableTypeInfo typesDo: [ :aType | types add: aType ].

	self assert: types size equals: 2.
	self assert: (types includes: 1 class).
	self assert: (types includes: 1.0 class)! !

!VariableTypeInfoTest methodsFor: 'tests' stamp: 'HAW 13/Sep/2026, 10:27:07 pm (UTC)'!
test41LiveTypeIsTheLiveTypeOfTheStoredTypes

	| variableTypeInfo |

	variableTypeInfo := VariableTypeInfo new initializeRawTypes: (Array new: 2).

	variableTypeInfo addType: SmallInteger.
	variableTypeInfo addType: Float.

	self assert: variableTypeInfo liveType printString equals: '<Number # SmallInteger | Float>'! !

!VariableTypeInfoTest class methodsFor: 'as yet unclassified' stamp: 'HAW 16/Oct/2018, 3:07:49 am (UTC)'!
createInstanceVariableRawTypesFor: anInstVarName

	anInstVarName = 'instVar3' ifTrue: [ ^ Array new: 1 ].
	anInstVarName = 'instVar4' ifTrue: [ ^ nil ].

	^super createInstanceVariableRawTypesFor: anInstVarName! !

!ManyMethodsTypeCheckerTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 12:56:12 am (UTC)'!
test01ManyMethodsCanBeTypeChecked

	| methodWithManyTypeErrorsTypeChecker methodWithTypeErrorTypeChecker typeChecker |

	typeChecker := ManyMethodsTypeChecker forAll: { TypeCheckerTestMethods >> #methodWithTypeError. TypeCheckerTestMethods >> #methodWithManyTypeErrors }.

	typeChecker value.

	methodWithTypeErrorTypeChecker := (TypeCheckerTestMethods >> #methodWithTypeError) typeCheck.
	methodWithManyTypeErrorsTypeChecker := (TypeCheckerTestMethods >> #methodWithManyTypeErrors) typeCheck.

	self assert: typeChecker errorsSize equals: methodWithTypeErrorTypeChecker errorsSize + methodWithManyTypeErrorsTypeChecker errorsSize.
	self assert: typeChecker warningsSize equals: methodWithTypeErrorTypeChecker warningsSize + methodWithManyTypeErrorsTypeChecker warningsSize.
! !

!ManyMethodsTypeCheckerTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 12:56:30 am (UTC)'!
test02ClassesCanBeTypeChecked

	| typeChecker typeCheckers |

	typeChecker := MethodTypeCheckerTest typeCheck.

	typeChecker value.

	typeCheckers := MethodTypeCheckerTest selectors collect: [ :aSelector |  (MethodTypeCheckerTest >> aSelector) typeCheck].
	typeCheckers := typeCheckers, (MethodTypeCheckerTest class selectors collect: [ :aSelector | (MethodTypeCheckerTest >> aSelector) typeCheck ]).

	self assert: typeChecker errorsSize equals: (typeCheckers sum: [ :aTypeCheker | aTypeCheker errorsSize ]).
	self assert: typeChecker warningsSize equals: (typeCheckers sum: [ :aTypeCheker | aTypeCheker warningsSize ]).
! !

!ManyMethodsTypeCheckerTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 12:57:20 am (UTC)'!
test03MethodsWithoutTypeAnnotationsLogsAProblem

	| typeChecker methodToCheck  |

	methodToCheck := TypeCheckerTestMethods >> #methodNotAnnotatingTypes.
	typeChecker := ManyMethodsTypeChecker forAll: { methodToCheck }.
	methodToCheck removeProperties.

	typeChecker value.

	self assert: 1 equals: typeChecker problemsSize.
	self assert: typeChecker errorsIsEmpty.
	self assert: typeChecker warningsIsEmpty.
! !

!ManyMethodsTypeCheckerTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 1:41:57 am (UTC)'!
test04ProblemsDetectIfNone

	| typeCheckProblem typeChecker |

	typeChecker := ManyMethodsTypeChecker forAll: { TypeCheckerTestMethods >> #methodWithNoReturnTypes }.
	typeChecker := typeChecker value.

	self assert: 1 equals: typeChecker problemsSize.

	typeCheckProblem := typeChecker problemsDetect: [ :aTypeCheckProblem | true ] ifNone: [ self fail ].
	self assert: typeCheckProblem receiver isMessageNode.
	self assert: #printString equals: typeCheckProblem selector key.
! !

!ManyMethodsTypeCheckerTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 1:45:37 am (UTC)'!
test05ProblemsDetectIfNoneValuesIfNoneWhenNoProblemFound

	| typeChecker |

	typeChecker := ManyMethodsTypeChecker forAll: { TypeCheckerTestMethods >> #methodWithoutTypeErrors }.
	typeChecker value.

	typeChecker problemsDetect: [ :aTypeCheckProblem | true ] ifNone: [ ^self ].

	self fail! !

!ManyMethodsTypeCheckerTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 1:47:48 am (UTC)'!
test06WarningsCollectsAllTypeCheckersWarnings

	| typeChecker |

	typeChecker := ManyMethodsTypeChecker forAll: { TypeCheckerTestMethods >> #methodWithWarningForError }.
	typeChecker value.

	self assert: typeChecker warnings notEmpty! !

!ManyMethodsTypeCheckerTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 1:56:07 am (UTC)'!
test07ErrorsDetectIfNone

	| typeChecker error |

	typeChecker := ManyMethodsTypeChecker forAll: { TypeCheckerTestMethods >> #methodWithManyTypeErrors }.
	typeChecker value.

	error := typeChecker errorsDetect: [ :anError | true ] ifNone: [ self fail ].
	self assert: #date equals: error selector key ! !

!ManyMethodsTypeCheckerTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 1:56:47 am (UTC)'!
test08ErrorsDetectIfNoneValuesIfNoneWhenNoProblemFound

	| typeChecker |

	typeChecker := ManyMethodsTypeChecker forAll: { TypeCheckerTestMethods >> #methodWithoutTypeErrors }.
	typeChecker value.

	typeChecker errorsDetect: [ :aTypeCheckProblem | true ] ifNone: [ ^self ].

	self fail

	! !

!ManyMethodsTypeCheckerTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 2:01:04 am (UTC)'!
test09ProblemsCollectsTypeCheckersProblems

	| typeChecker |

	typeChecker := ManyMethodsTypeChecker forAll: { TypeCheckerTestMethods >> #methodWithNoReturnTypes }.
	typeChecker := typeChecker value.

	self assert: typeChecker problems notEmpty
! !

!ManyMethodsTypeCheckerTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 2:05:32 am (UTC)'!
test10WarningsDetectIfNone

	| typeChecker typeWarning |

	typeChecker := ManyMethodsTypeChecker forAll: { TypeCheckerTestMethods >> #methodWithWarningForError. }.
	typeChecker value.

	typeWarning := typeChecker warningsDetect: [ :aTypeWarning | true ] ifNone: [ self fail ].
	self assert: typeWarning receiver isMessageNode.
	self assert: #first equals: typeWarning selector key.
! !

!ManyMethodsTypeCheckerTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 2:06:37 am (UTC)'!
test11WarningsDetectIfNoneValuesIfNoneWhenNoProblemFound

	| typeChecker |

	typeChecker := ManyMethodsTypeChecker forAll: { TypeCheckerTestMethods >> #methodWithoutTypeErrors }.
	typeChecker value.

	typeChecker warningsDetect: [ :aTypeCheckProblem | true ] ifNone: [ ^self ].

	self fail

	! !

!ManyMethodsTypeCheckerTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 2:08:37 am (UTC)'!
test12HasErrorsReturnsTrueIfATypeCheckerHasErrors

	| typeChecker |

	typeChecker := ManyMethodsTypeChecker forAll: { TypeCheckerTestMethods >> #methodWithTypeError }.
	typeChecker value.

	self assert: typeChecker hasErrors ! !

!ManyMethodsTypeCheckerTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 2:09:53 am (UTC)'!
test13HasErrorsReturnsFalseWhenNoErrorFound

	| typeChecker |

	typeChecker := ManyMethodsTypeChecker forAll: { TypeCheckerTestMethods >> #methodWithoutTypeErrors }.
	typeChecker value.

	self deny: typeChecker hasErrors ! !

!ManyMethodsTypeCheckerTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 2:12:26 am (UTC)'!
test14ErrorsCollectsAllTypeCheckersErrors

	| typeChecker |

	typeChecker := ManyMethodsTypeChecker forAll: { TypeCheckerTestMethods >> #methodWithTypeError }.
	typeChecker value.

	self assert: typeChecker errors notEmpty ! !

!ManyMethodsTypeCheckerTest methodsFor: 'tests' stamp: 'HAW 12/Aug/2019, 2:15:01 am (UTC)'!
test15HasErrorsOrWarnings

	| typeChecker |

	typeChecker := ManyMethodsTypeChecker forAll: { TypeCheckerTestMethods >> #methodWithTypeError }.
	typeChecker value.

	self assert: typeChecker hasErrorsOrWarnings ! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 6:42:49 pm (UTC)'!
test11IfNotNilFiltersUndefinedObjectType

	self assertHasNoTypeErrorsAndWarnings: #ifNotNilCheck.
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 6:41:15 pm (UTC)'!
test12IfNotNilDoesNotFiltersUndefinedObjectTypeForNotCheckedObject

	self
		typeCheck: #ifNotNilCheckAccesingOtherObject
		andAssert: [ :typeChecker |
			self assert: 1 equals: typeChecker errorsSize.
			self assert: typeChecker warningsIsEmpty ]

	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 6:44:05 pm (UTC)'!
test13ComparingForNilWithIfTrueIfFalse

	self assertHasNoTypeErrorsAndWarnings: #comparingForNilWithIfTrueIfFalse.
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 6:44:15 pm (UTC)'!
test14ComparingForNilWithIfTrueIfFalseWhenNilFiltersOtherTypes

	self assertHasNoTypeErrorsAndWarnings: #comparingForNilWithIfTrueIfFalseWhenNilFiltersOtherTypes.
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 6:45:28 pm (UTC)'!
test15ComparingForNilWithIfTrueIfFalseWhenNilKeepsUndefinedObject

	| error |

	self
		typeCheck: #comparingForNilWithIfTrueIfFalseWhenNilKeepsUndefinedObject
		andAssert: [:typeChecker |
			self assert: 1 equals: typeChecker errorsSize.

			error := typeChecker errors first.
			self assert: 1 equals: error notImplementedSize.
			self assert: 'temp1' equals: error receiver key.
			self assert: (error selector isNamed: #*) ]! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 6:45:40 pm (UTC)'!
test16NestedIfNotNilFiltersUndefinedObjectType

	self assertHasNoTypeErrorsAndWarnings: #nestedIfNotNilCheck.
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 6:46:16 pm (UTC)'!
test17NestedIfNotNilDoesNotFilterUndefinedObjectWhenOutsideRightIfNotNil

	| error |

	self
		typeCheck: #nestedIfNotNilCheckErrorsWhenOutsideOfRightIfNotNil
		andAssert: [ :typeChecker |
			self assert: 1 equals: typeChecker errorsSize.

			error := typeChecker errors first.
			self assert: 1 equals: error notImplementedSize.
			self assert: 'temp2' equals: error receiver key.
			self assert: (error selector isNamed: #*) ]! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 6:46:26 pm (UTC)'!
test18IfNilAssumesUndefinedObjectAsType

	self assertHasNoTypeErrorsAndWarnings: #ifNilCheck.
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 6:46:38 pm (UTC)'!
test19NestedIfNilAssumesUndefinedObjectAsType

	self assertHasNoTypeErrorsAndWarnings: #nestedIfNilCheck.
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 6:47:11 pm (UTC)'!
test20NestedIfNilDoesUseUndefinedObjectWhenOutsideRightIfNil

	| error |

	self
		typeCheck: #nestedIfNilCheckErrorsWhenOutsideOfRightIfNil
		andAssert: [:typeChecker |
			self assert: 1 equals: typeChecker errorsSize.

			error := typeChecker errors first.
			self assert: 1 equals: error notImplementedSize.
			self assert: 'temp2' equals: error receiver key.
			self assert: (error selector isNamed: #subclasses) ]! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 6:47:29 pm (UTC)'!
test21IfNilIfNotNilWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #ifNilIfNotNil.
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 6:48:59 pm (UTC)'!
test22IfNotNilIfNilWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #ifNotNilIfNil.
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 6:50:43 pm (UTC)'!
test23EqualsNilIfTrueIfFalseWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #equalsNilIfTrueIfFalse.
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 6:53:26 pm (UTC)'!
test24EqualsNilIfTrueWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #equalsNilIfTrue
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 6:55:10 pm (UTC)'!
test25IdenticalToNilIfTrueWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #identicalToNilIfTrue
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 6:56:48 pm (UTC)'!
test26EqualsNilIfFalseWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #equalsNilIfFalse.
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 7:02:24 pm (UTC)'!
test27IdenticalToNilIfFalseWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #identicalToNilIfFalse.
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 7:04:48 pm (UTC)'!
test28EqualsToNilIfFalseIfTrueWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #equalsNilIfFalseIfTrue.
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 7:05:26 pm (UTC)'!
test29IdenticalToNilIfFalseIfTrueWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #identicalToNilIfFalseIfTrue.
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 7:13:08 pm (UTC)'!
test30nilEqualsToIfTrueIfFalseOrIfFalseIfTrueWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #nilEqualsToIfTrueIfFalseOrIfFalseIfTrue.
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 7:14:08 pm (UTC)'!
test31nilEqualsToIfTrueOrIfFalseWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #nilEqualsToIfTrueOrIfFalse! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 21/Aug/2019, 2:13:39 am (UTC)'!
test32_01_nilNotIdenticalOrEqualToWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #nilNotEqualOrIdenticalIdenticalTo! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 7:17:53 pm (UTC)'!
test32nilIdenticalToWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #nilIdenticalTo! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 7:26:51 pm (UTC)'!
test33NotEqualToNilWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #notEqualToNil! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 7:28:25 pm (UTC)'!
test34NotIdenticalToNilWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #notIdenticalToNil! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 7:32:22 pm (UTC)'!
test35isNilWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #isNilCondition! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 8:03:19 pm (UTC)'!
test36notNilWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #notNilCondition! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 9:52:24 pm (UTC)'!
test37TypeCastWithEqualOrIdenticalToWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #typeCastWithEqualOrIdenticalTo! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 9:52:31 pm (UTC)'!
test38TypeCastWithNotEqualOrNotIdenticalToWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #typeCastWithNotEqualOrNotIdenticalTo! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 9:52:37 pm (UTC)'!
test39TypeCastToUsingEqualOrIdenticalToWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #typeCastToWithEqualOrIdenticalTo! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 2/Aug/2019, 9:54:39 pm (UTC)'!
test40TypeCastToUsingNotEqualOrNotIdenticalToWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #typeCastToWithNotEqualOrNotIdenticalTo! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 3/Aug/2019, 1:06:46 pm (UTC)'!
test41TypeCastUsingIsKindOfToWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #typeCastUsingIsKindOf! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 3/Aug/2019, 1:27:45 pm (UTC)'!
test42TypeCheckMessageWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #typeCheckMessage! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 3/Aug/2019, 1:53:54 pm (UTC)'!
test43TypeCheckMessageSentToSelfWorksAsExpected

	| typeChecker |

	typeChecker := (Morph>>#buildDebugMenu:) typeCheck.

	self assert: typeChecker hasNoErrorsAndWarnings
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 3/Aug/2019, 6:49:19 pm (UTC)'!
test44TypeCheckMessageWorksAsExpected

	self assertHasNoTypeErrorsAndWarnings: #typeCheckMessageNestedInsideIfNotNil! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 6/Aug/2019, 5:50:18 pm (UTC)'!
test46TypeCastRejectsCanBeNested

	self assertHasNoTypeErrorsAndWarnings: #nestedRejects! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 6/Aug/2019, 5:50:40 pm (UTC)'!
test47IsKindOfCastingAllowsSubtypes

	self assertHasNoTypeErrorsAndWarnings: #isKindOfKeepsSubtypes! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 9/Aug/2019, 2:19:55 pm (UTC)'!
test48IfNotNilWithBlockArgumentFiltersUndefinedObject

	self assertHasNoTypeErrorsAndWarnings: #ifNotNilCheckWithArgument! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 9/Aug/2019, 6:06:39 pm (UTC)'!
test49TypeCastWithBlockInRejectBlockKeepsCastingStrategy

	self assertHasNoTypeErrorsAndWarnings: #castWithBlockInRejectBlock! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 9/Aug/2019, 6:53:19 pm (UTC)'!
test50TypeCastWithoutBlockShouldFail

	self
		typeCheck: #ifNotNilWithoutBlock
		andAssert: [ :typeChecker | self assert: 1 equals: typeChecker errorsSize ]
 ! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 9/Aug/2019, 11:12:22 pm (UTC)'!
test51NotNilAndFiltersUndefinedObject

	self assertHasNoTypeErrorsAndWarnings: #notNilAnd
		! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 10/Aug/2019, 4:23:58 pm (UTC)'!
test52CascasdeMessageSendAreTypeChecked

	| methodToCheck typeChecker |

	methodToCheck := TypeCheckerTestMethods >> #cascadeMessageSend.

	typeChecker := methodToCheck typeCheck.

	self assert: 1 equals: typeChecker errorsSize.
	self assert: #odd equals: typeChecker errors anyOne notImplemented first selector! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 10/Aug/2019, 4:28:24 pm (UTC)'!
test53TypeCastWorksOnCascadeMessageSends

	self assertHasNoTypeErrorsAndWarnings: #cascadeMessageSendWithTypeCast
		! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 19/Aug/2019, 5:21:00 pm (UTC)'!
test54IfNilWithReturnRejectsNilInNextColaborations

	self assertHasNoTypeErrorsAndWarnings: #ifNilWithReturn
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 21/Aug/2019, 8:47:46 pm (UTC)'!
test55TypeCheckMessageWithSubclassesReturningFalse

	self assertHasNoTypeErrorsAndWarnings: #typeCheckMessageWithFalseInSubclass
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 30/Dec/2026, 10:43:23 pm (UTC)'!
test56Float_store_on_hasNoTypeErrors

	| methodToCheck typeChecker |

	methodToCheck := Float >> #storeOn:base:.

	typeChecker := methodToCheck typeCheck.

	self assert: typeChecker hasNoErrorsAndWarnings.
	self deny: typeChecker hasAlerts! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 21/Aug/2019, 8:48:42 pm (UTC)'!
test57TypeCheckMessageWithFalse_True_False_InSubclassesCastCorrectly


	self assertHasNoTypeErrorsAndWarnings: #typeCheckMessageWithFalse_True_False_InSubclasses
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 20/Aug/2019, 9:46:40 pm (UTC)'!
test58TypeCheckMessageWithReturnOnIfTrueRejectsTypeInNextColaborations

	self assertHasNoTypeErrorsAndWarnings: #typeCheckMessageWithReturnOnIfTrue
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 20/Aug/2019, 9:46:51 pm (UTC)'!
test59TypeCheckMessageWithReturnOnIfFalseRejectsTypeInNextColaborations

	self assertHasNoTypeErrorsAndWarnings: #typeCheckMessageWithReturnOnIfFalse
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 20/Aug/2019, 10:31:38 pm (UTC)'!
test60TypeCastWithReturnOnIfTrueRejectsTypeInNextColaborations

	self assertHasNoTypeErrorsAndWarnings: #typeCastWithReturnOnIfTrue
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 20/Aug/2019, 10:32:49 pm (UTC)'!
test61TypeCastWithReturnOnIfFalseRejectsTypeInNextColaborations

	self assertHasNoTypeErrorsAndWarnings: #typeCastWithReturnOnIfFalse
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 22/Aug/2019, 12:29:08 am (UTC)'!
test62ifNotNilifNotNilWithMoreThanAMessageSendAndNilAsValue

	| methodToCheck testMethods typeChecker |

	testMethods := TypeCheckerTestMethods new.
	testMethods
		ifNotNilifNotNil: nil;
		ifNotNilifNotNil: testMethods.

	methodToCheck := TypeCheckerTestMethods >> #ifNotNilifNotNil:.

	typeChecker := methodToCheck typeCheck.

	self assert: typeChecker hasNoErrorsAndWarnings 	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 22/Aug/2019, 1:55:31 am (UTC)'!
test63orCheck

	self assertHasNoTypeErrorsAndWarnings: #orCheck
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 22/Aug/2019, 2:15:15 am (UTC)'!
test64notNilAndIfTrue

	self assertHasNoTypeErrorsAndWarnings: #notNilAndIfTrue
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 22/Aug/2019, 2:18:50 am (UTC)'!
test65isNilOr

	self assertHasNoTypeErrorsAndWarnings: #isNilOr
	! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 22/Aug/2019, 9:52:59 pm (UTC)'!
test66DoesNotFailsWithMessageSendAsConditionOfIfTrueWithCascadeSend

	self
		shouldnt: [ self assertHasNoTypeErrorsAndWarnings: #messageSendAsConditionOfIfTrueWithCascadeSend ]
		raise: Error! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 22/Aug/2019, 2:36:35 am (UTC)'!
test66orWithoutMessageAsReceiverShouldNotError

	self
		shouldnt: [ self assertHasNoTypeErrorsAndWarnings: #orWithoutMessageAsReceiver ]
		raise: Error! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 22/Aug/2019, 2:36:05 am (UTC)'!
test67andWithoutMessageAsReceiverShouldNotError

	self
		shouldnt: [ self assertHasNoTypeErrorsAndWarnings: #andWithoutMessageAsReceiver ]
		raise: Error! !

!MethodTypeCheckerTest methodsFor: 'tests - casting' stamp: 'HAW 22/Aug/2019, 7:45:43 pm (UTC)'!
test68DoesNotFailsWithIfTrueSendInCascadeMode

	self
		shouldnt: [ self assertHasNoTypeErrorsAndWarnings: #ifTrueCascadeSend ]
		raise: Error! !

!MethodTypeCheckerTest methodsFor: 'tests - type checking' stamp: 'HAW 30/Dec/2026, 10:43:23 pm (UTC)'!
test01MethodNotAnnotatingTypesGeneratesAnAlert

	| methodToCkeck typeChecker |

	methodToCkeck := TypeCheckerTestMethods >> #methodNotAnnotatingTypes.
	methodToCkeck removeProperties.

	typeChecker := methodToCkeck typeCheck.

	self assert: 1 equals: typeChecker alertsSize.
	self assert: MethodNotAnnotatingTypesIssue problemDescription equals: typeChecker alerts anyOne problemDescription! !

!MethodTypeCheckerTest methodsFor: 'tests - type checking' stamp: 'HAW 6/Aug/2019, 2:42:24 pm (UTC)'!
test02EmptyMethodDoesNotGenerateWarningsOrErrors

	| methodToCkeck typeChecker |

	methodToCkeck := TypeCheckerTestMethods >> #emptyMethod.

	typeChecker := methodToCkeck typeCheck.

	self assert: typeChecker errorsIsEmpty.
	self assert: typeChecker warningsIsEmpty! !

!MethodTypeCheckerTest methodsFor: 'tests - type checking' stamp: 'HAW 30/Dec/2026, 10:43:23 pm (UTC)'!
test03MessageSendNotUnderstoodByReceiverGeneratesError

	| methodToCheck typeChecker typeError notImplemented |

	methodToCheck := TypeCheckerTestMethods >> #methodWithTypeError.

	typeChecker := methodToCheck typeCheck.

	self assert: 1 equals: typeChecker errorsSize.
	self assert: typeChecker warningsIsEmpty.

	typeError := typeChecker errors anyOne.

	self assert: methodToCheck asMethodReference equals: typeError methodReference.
	self assert: 1 equals: typeError receiver key.
	self assert: #date equals: typeError selector key.

	notImplemented := typeError notImplemented.
	self assert: 1 equals: notImplemented size.
	self assert: SmallInteger equals: notImplemented first actualClass.
	self assert: #date equals: notImplemented first selector.! !

!MethodTypeCheckerTest methodsFor: 'tests - type checking' stamp: 'HAW 6/Aug/2019, 2:43:23 pm (UTC)'!
test04MessageUnderstooodByReceiverDoesNotGenerateErrors

	| methodToCkeck typeChecker |

	methodToCkeck := TypeCheckerTestMethods >> #methodWithoutTypeErrors.

	typeChecker := methodToCkeck typeCheck.

	self assert: typeChecker errorsIsEmpty.
	self assert: typeChecker warningsIsEmpty ! !

!MethodTypeCheckerTest methodsFor: 'tests - type checking' stamp: 'HAW 30/Dec/2026, 10:43:23 pm (UTC)'!
test05ErrorsWhenNoTypeImplementMessageSent

	| typeError notImplemented typesNotImplementingSelector |

	self
		typeCheck: #methodWithTypeErrorWithManyNotImplemented
		andAssert: [ :typeChecker |
			self assert: 1 equals: typeChecker errorsSize.
			self assert: typeChecker warningsIsEmpty.

			typeError := typeChecker errors anyOne.

			self assert: (TypeCheckerTestMethods>>#methodWithTypeErrorWithManyNotImplemented) asMethodReference equals: typeError methodReference.
			self assert: 'temp1' equals: typeError receiver key.
			self assert: #date equals: typeError selector key.

			notImplemented := typeError notImplemented.
			self assert: 2 equals: notImplemented size.

			typesNotImplementingSelector := typeError notImplementedTypes.
			self assert: 2 equals: typesNotImplementingSelector size.
			self assert: (typesNotImplementingSelector includes: SmallInteger).
			self assert: (typesNotImplementingSelector includes: String) ]! !

!MethodTypeCheckerTest methodsFor: 'tests - type checking' stamp: 'HAW 6/Aug/2019, 2:47:40 pm (UTC)'!
test06DifferentErrorsAreReported

	| methodToCheck typeChecker typeError |

	methodToCheck := TypeCheckerTestMethods >> #methodWithManyTypeErrors.

	typeChecker := methodToCheck typeCheck.

	self assert: 2 equals: typeChecker errorsSize.
	self assert: typeChecker warningsIsEmpty.

	typeError := typeChecker errorsDetect: [ :aTypeError | aTypeError receiver key = 1 ] ifNone: [ self fail ].
	self assert: 1 equals: typeError receiver key.
	self assert: #date equals: typeError selector key.
	self assert: 1 equals: typeError notImplementedSize.
	self assert: (typeError notImplementedIncludesType: SmallInteger).

	typeError := typeChecker errorsDetect: [ :aTypeError | aTypeError receiver key = 'hello' ] ifNone: [ self fail ].
	self assert: 'hello' equals: typeError receiver key.
	self assert: #factorial equals: typeError selector key.
	self assert: 1 equals: typeError notImplementedSize.
	self assert: (typeError notImplementedIncludesType: String).
! !

!MethodTypeCheckerTest methodsFor: 'tests - type checking' stamp: 'HAW 30/Dec/2026, 10:43:23 pm (UTC)'!
test07ReceiverWithoutTypesGeneratesAnAlert

	| typeCheckProblem |

	self
		typeCheck: #methodWithReceiverWithNoTypes
		andAssert: [ :typeChecker |
			self assert: 1 equals: typeChecker alertsSize.
			self assert: typeChecker errorsIsEmpty.
			self assert: typeChecker warningsIsEmpty.

			typeCheckProblem := typeChecker alertsDetect: [ :aTypeCheckWarning | aTypeCheckWarning receiver key = 'temp1' ] ifNone: [ self fail ].
			self assert: #date equals: typeCheckProblem selector key.
			self assert: TypeCheckingDragonIncompleteInformation noTypesCollectedDescription equals: typeCheckProblem problemDescription ]! !

!MethodTypeCheckerTest methodsFor: 'tests - type checking' stamp: 'HAW 30/Dec/2026, 10:43:23 pm (UTC)'!
test08GivesAWarningWhenReceiversTypeHasAnError

	| methodToCheck typeChecker typeWarning |

	methodToCheck := TypeCheckerTestMethods >> #methodWithWarningForError.

	typeChecker := methodToCheck typeCheck.

	self assert: 1 equals: typeChecker warningsSize.
	self assert: 1 equals: typeChecker errorsSize.

	typeWarning := typeChecker warningsDetect: [ :aTypeWarning | true ] ifNone: [ self fail ].
	self assert: typeWarning receiver isMessageNode.
	self assert: #first equals: typeWarning selector key.
	self
		assert: (TypeCheckingDragonWarning canNotDeduceReceiverTypeDueToDescription: (
			IncompleteTypeInfoError missingImplementationDescriptionOf: (MethodReference class: SmallInteger selector: #date)))
		equals: typeWarning problemDescription! !

!MethodTypeCheckerTest methodsFor: 'tests - type checking' stamp: 'HAW 30/Dec/2026, 10:43:23 pm (UTC)'!
test09WhenMethodHasNoReturnTypesAnAlertIsAdded

	| methodToCheck typeChecker typeCheckProblem |

	methodToCheck := TypeCheckerTestMethods >> #methodWithNoReturnTypes.
	methodToCheck initializeTypeInformation.

	typeChecker := methodToCheck typeCheck.

	self assert: 1 equals: typeChecker alertsSize.
	self assert: typeChecker errorsIsEmpty.
	self assert: typeChecker warningsIsEmpty.

	typeCheckProblem := typeChecker alertsDetect: [ :aTypeCheckProblem | true ] ifNone: [ self fail ].
	self assert: typeCheckProblem receiver isMessageNode.
	self assert: #printString equals: typeCheckProblem selector key.
	self
		assert: (TypeCheckingDragonIncompleteInformation canNotDeduceReceiverTypeDueToDescription: (
			(IncompleteTypeInfoWarning noReturnTypesDescriptionOf: methodToCheck asMethodReference)))
		equals: typeCheckProblem problemDescription! !

!MethodTypeCheckerTest methodsFor: 'tests - type checking' stamp: 'HAW 19/Jul/2019, 8:39:47 pm (UTC)'!
test10PrimitiveMethodsAreNotTypedChecked

	| methodToCheck typeChecker |

	methodToCheck := Array >> #elementsForwardIdentityTo:.

	typeChecker := methodToCheck typeCheck.

	self assert: typeChecker hasNoErrorsAndWarnings
	! !

!MethodTypeCheckerTest methodsFor: 'assertions' stamp: 'HAW 2/Aug/2019, 6:43:43 pm (UTC)'!
assertHasNoTypeErrorsAndWarnings: aSelector

	self
		typeCheck: aSelector
		andAssert: [ :typeChecker | self assert: typeChecker hasNoErrorsAndWarnings ]
! !

!MethodTypeCheckerTest methodsFor: 'assertions' stamp: 'HAW 2/Aug/2019, 6:42:05 pm (UTC)'!
typeCheck: aSelector andAssert: assertionsBlock

	| methodToCheck typeChecker |

	methodToCheck := TypeCheckerTestMethods >> aSelector.
	TypeCheckerTestMethods new perform: aSelector.

	typeChecker := methodToCheck typeCheck.

	assertionsBlock value: typeChecker

	! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'type checking' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
typeCheckerForAll: aCollectionOfSelectors

	| methodsToCheck |

	methodsToCheck := aCollectionOfSelectors collect: [ :aSelector | ManyTypeCheckerDragonTestMethods >> aSelector ].

	^(ManyMethodsTypeCheckerDragon forAll: methodsToCheck) value! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'type checking' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
typeCheckerOf: aCompiledMethod

	^(MethodTypeCheckerDragon for: aCompiledMethod) value! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'type checking' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
typeCheckersOfMethodsOf: aBehavior

	^aBehavior selectors asArray collect: [ :aSelector | self typeCheckerOf: aBehavior >> aSelector ]! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
test01ManyMethodsCanBeTypeChecked

	| typeChecker methodWithTypeErrorTypeChecker methodWithManyTypeErrorsTypeChecker |

	typeChecker := self typeCheckerForAll: #(#methodWithTypeError #methodWithManyTypeErrors).
	methodWithTypeErrorTypeChecker := self typeCheckerOf: ManyTypeCheckerDragonTestMethods >> #methodWithTypeError.
	methodWithManyTypeErrorsTypeChecker := self typeCheckerOf: ManyTypeCheckerDragonTestMethods >> #methodWithManyTypeErrors.

	self
		assert: typeChecker errorsSize
		equals: methodWithTypeErrorTypeChecker errorsSize + methodWithManyTypeErrorsTypeChecker errorsSize.
	self
		assert: typeChecker warningsSize
		equals: methodWithTypeErrorTypeChecker warningsSize + methodWithManyTypeErrorsTypeChecker warningsSize! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
test02ClassesCanBeTypeChecked

	| typeChecker typeCheckers |

	typeChecker := (ManyMethodsTypeCheckerDragon forClass: MethodTypeCheckerDragonTest) value.
	typeCheckers := (self typeCheckersOfMethodsOf: MethodTypeCheckerDragonTest),
		(self typeCheckersOfMethodsOf: MethodTypeCheckerDragonTest class).

	self
		assert: typeChecker errorsSize
		equals: (typeCheckers sum: [ :aTypeChecker | aTypeChecker errorsSize ]).
	self
		assert: typeChecker warningsSize
		equals: (typeCheckers sum: [ :aTypeChecker | aTypeChecker warningsSize ])! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
test03MethodsWithoutTypeAnnotationsGenerateAnAlert

	| typeChecker |

	(ManyTypeCheckerDragonTestMethods >> #methodNotAnnotatingTypes) removeProperties.

	typeChecker := self typeCheckerForAll: #(#methodNotAnnotatingTypes).

	self assert: typeChecker alertsSize equals: 1.
	self assert: typeChecker errorsIsEmpty.
	self assert: typeChecker warningsIsEmpty! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
test04AlertsDetectIfNone

	| typeChecker alert |

	typeChecker := self typeCheckerForAll: #(#methodWithReceiverWithNoTypes).

	self assert: typeChecker alertsSize equals: 1.
	alert := typeChecker alertsDetect: [ :anAlert | true ] ifNone: [ self fail ].
	self assert: alert receiver isTemp.
	self assert: alert selector key equals: #date! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
test05AlertsDetectIfNoneValuesIfNoneWhenNoAlertFound

	| typeChecker |

	typeChecker := self typeCheckerForAll: #(#methodWithoutTypeErrors).

	self assert: (typeChecker alertsDetect: [ :anAlert | true ] ifNone: [ #none ]) equals: #none! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
test06WarningsCollectsAllTypeCheckersWarnings

	| typeChecker |

	typeChecker := self typeCheckerForAll: #(#methodWithWarningForError).

	self assert: typeChecker warnings notEmpty! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
test07ErrorsDetectIfNone

	| typeChecker error |

	typeChecker := self typeCheckerForAll: #(#methodWithManyTypeErrors).

	error := typeChecker errorsDetect: [ :anError | true ] ifNone: [ self fail ].
	self assert: error selector key equals: #date! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
test08ErrorsDetectIfNoneValuesIfNoneWhenNoErrorFound

	| typeChecker |

	typeChecker := self typeCheckerForAll: #(#methodWithoutTypeErrors).

	self assert: (typeChecker errorsDetect: [ :anError | true ] ifNone: [ #none ]) equals: #none! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
test09AlertsCollectsAllTypeCheckersAlerts

	| typeChecker |

	typeChecker := self typeCheckerForAll: #(#methodWithReceiverWithNoTypes).

	self assert: typeChecker alerts notEmpty! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:47:17 pm (UTC)'!
test10WarningsDetectIfNone

	| typeChecker warning |

	typeChecker := self typeCheckerForAll: #(#methodWithWarningForError).

	warning := typeChecker warningsDetect: [ :aWarning | true ] ifNone: [ self fail ].
	self assert: warning receiver isMessageNode.
	self assert: warning selector key equals: #first! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:10:36 pm (UTC)'!
test11WarningsDetectIfNoneValuesIfNoneWhenNoWarningFound

	| typeChecker |

	typeChecker := self typeCheckerForAll: #(#methodWithoutTypeErrors).

	self assert: (typeChecker warningsDetect: [ :aWarning | true ] ifNone: [ #none ]) equals: #none! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:10:36 pm (UTC)'!
test12HasErrorsReturnsTrueIfATypeCheckerHasErrors

	self assert: (self typeCheckerForAll: #(#methodWithTypeError)) hasErrors! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:10:36 pm (UTC)'!
test13HasErrorsReturnsFalseWhenNoErrorFound

	self deny: (self typeCheckerForAll: #(#methodWithoutTypeErrors)) hasErrors! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:10:36 pm (UTC)'!
test14ErrorsCollectsAllTypeCheckersErrors

	self assert: (self typeCheckerForAll: #(#methodWithTypeError)) errors notEmpty! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:10:36 pm (UTC)'!
test15HasErrorsOrWarnings

	self assert: (self typeCheckerForAll: #(#methodWithTypeError)) hasErrorsOrWarnings! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
test16HasAlertsWhenATypeCheckerHasAlerts

	self assert: (self typeCheckerForAll: #(#methodWithReceiverWithNoTypes)) hasAlerts.
	self deny: (self typeCheckerForAll: #(#methodWithoutTypeErrors)) hasAlerts! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
test17HasNoErrorsAndWarningsWhenNoTypeCheckerHasThem

	self assert: (self typeCheckerForAll: #(#methodWithoutTypeErrors)) hasNoErrorsAndWarnings.
	self deny: (self typeCheckerForAll: #(#methodWithTypeError)) hasNoErrorsAndWarnings! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
test18ErrorsAndWarningsAreListedUnderTheReferenceOfTheirMethod

	| typeChecker listed |

	typeChecker := self typeCheckerForAll: #(#methodWithoutTypeErrors #methodWithTypeError).
	listed := typeChecker errorsAndWarningsAsMethodReferencesWithAlerts: false.

	self assert: listed size equals: 2.
	self assert: listed first equals: (ManyTypeCheckerDragonTestMethods >> #methodWithTypeError) asMethodReference.
	self assert: listed second displayStringOrText equals: '  Error: #date not implemented in SmallInteger'! !

!ManyMethodsTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
test19AllTheClassesOfACollectionCanBeTypeChecked

	| typeChecker |

	typeChecker := (ManyMethodsTypeCheckerDragon forAllClasses: { ManyTypeCheckerDragonTestMethods. TypeCheckerDragonTestMethods }) value.

	self
		assert: typeChecker errorsSize
		equals: (ManyMethodsTypeCheckerDragon forClass: ManyTypeCheckerDragonTestMethods) value errorsSize
			+ (ManyMethodsTypeCheckerDragon forClass: TypeCheckerDragonTestMethods) value errorsSize! !

!MethodTypeCheckerDragonTest methodsFor: 'type checking' stamp: 'HAW 30/Dec/2026, 8:40:52 pm (UTC)'!
performMethodWithClass: aClass andSelector: aSelector typeCheckAndAssert: anAssertionBlock

	aClass new perform: aSelector.

	self typeCheckOn: aClass >> aSelector andAssert: anAssertionBlock! !

!MethodTypeCheckerDragonTest methodsFor: 'type checking' stamp: 'HAW 30/Dec/2026, 8:40:52 pm (UTC)'!
performMethodWithSelector: aSelector typeCheckAndAssert: anAssertionBlock

	self
		performMethodWithClass: TypeCheckerDragonTestMethods
		andSelector: aSelector
		typeCheckAndAssert: anAssertionBlock! !

!MethodTypeCheckerDragonTest methodsFor: 'type checking' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
typeCheckOn: aCompiledMethod andAssert: anAssertionBlock

	| typeChecker |

	typeChecker := (MethodTypeCheckerDragon for: aCompiledMethod) value.

	anAssertionBlock value: typeChecker value: aCompiledMethod! !

!MethodTypeCheckerDragonTest methodsFor: 'type checking' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
typeCheckWithSelector: aSelector andAssert: anAssertionBlock

	self typeCheckOn: TypeCheckerDragonTestMethods >> aSelector andAssert: anAssertionBlock! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
test01MethodTypedCorrectlyDoesNotGenerateIssues

	self typeCheckWithSelector: #methodTypedCorrectlyEnableTyping andAssert: [ :typeChecker :methodChecked |
		self deny: typeChecker hasIssues.
		self assert: typeChecker method equals: methodChecked.
		self assert: typeChecker methodClass equals: TypeCheckerDragonTestMethods.
		self assert: typeChecker methodReference equals: methodChecked asMethodReference.
		self assert: typeChecker methodSelector equals: methodChecked selector.
		self assert: typeChecker classAndSelector equals: methodChecked classAndSelector ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 7:37:00 pm (UTC)'!
test02MethodThatDoesNotAnnotateTypesGeneratesAnIssue

	| methodToCheck |

	methodToCheck := TypeCheckerDragonTestMethods >> #methodTypedCorrectlyEnableTyping.
	methodToCheck removeProperties.

	self typeCheckOn: methodToCheck andAssert: [ :typeChecker :methodChecked |
		self assert: typeChecker issues size equals: 1.
		self
			assert: typeChecker issues anyOne problemDescription
			equals: MethodNotAnnotatingTypesIssue problemDescription.
		self assert: typeChecker issues anyOne compiledMethod equals: methodToCheck ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 7:38:16 pm (UTC)'!
test03PrimitiveMethodsAreNotTypeChecked

	self typeCheckWithSelector: #methodWithPrimitive andAssert: [ :typeChecker :methodChecked |
		self deny: typeChecker hasIssues ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 7:38:16 pm (UTC)'!
test04MethodWithMessageNotUnderstoodByReceiverGeneratesError

	self typeCheckWithSelector: #methodWithMessageNotUnderstood andAssert: [ :typeChecker :methodChecked | | error |
		self assert: typeChecker issues size equals: 1.
		error := typeChecker errors anyOne.
		self assert: error problemDescription equals: '#not not implemented in String'.
		self assert: error compiledMethod equals: methodChecked.
		self assert: error receiver key equals: 'false'.
		self assert: error selector key equals: #not.
		self assert: error notImplementedTypes includes: String ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
test05MethodWithTypeErrorOnMessageReceiverGeneratesAWarning

	self typeCheckWithSelector: #methodWithMessageNestedNotUnderstoodOnReceiver andAssert: [ :typeChecker :methodChecked | | warning |
		self assert: typeChecker issues size equals: 2.
		self assert: typeChecker errors size equals: 1.
		self assert: typeChecker warnings size equals: 1.
		warning := typeChecker warnings anyOne.
		self
			assert: warning problemDescription
			equals: (TypeCheckingDragonWarning canNotDeduceReceiverTypeDueToDescription: '#not not implemented in String').
		self assert: warning compiledMethod equals: methodChecked.
		self assert: warning selector key equals: #not ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 7:39:54 pm (UTC)'!
test06MethodWithManyTypeErrorsOnMessageGeneratesAnErrorAndAWarning

	self typeCheckWithSelector: #methodWithManyMessageNotUnderstood andAssert: [ :typeChecker :methodChecked | | warning |
		self assert: typeChecker issues size equals: 2.
		self assert: typeChecker errors size equals: 1.
		self assert: typeChecker warnings size equals: 1.
		warning := typeChecker warnings anyOne.
		self assert: warning receiver receiver key equals: 'false'.
		self assert: warning receiver selector key equals: #not.
		self assert: warning selector key equals: #factorial ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:34:48 pm (UTC)'!
test07MethodWithMessageWithNoReceiverTypeGeneratesAnAlert

	self typeCheckWithSelector: #methodWithReceiverWithNoTypes andAssert: [ :typeChecker :methodChecked | | alert |
		self assert: typeChecker issues size equals: 1.
		alert := typeChecker alerts anyOne.
		self
			assert: alert problemDescription
			equals: TypeCheckingDragonIncompleteInformation noTypesCollectedDescription.
		self assert: alert compiledMethod equals: methodChecked.
		self assert: alert receiver key equals: 'nilVariableWithNoType'.
		self assert: alert selector key equals: #size ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 7:41:20 pm (UTC)'!
test08MethodWithMessageNotUnderstoodInArgumentsGeneratesAnErrorForEachOne

	self typeCheckWithSelector: #methodWithMessageArgumentToResolve andAssert: [ :typeChecker :methodChecked |
		self assert: typeChecker issues size equals: 2.
		self assert: typeChecker errors size equals: 2.
		self assert: typeChecker errors first receiver key equals: '10'.
		self assert: typeChecker errors first selector key equals: #factorial.
		self assert: typeChecker errors second receiver key equals: '5'.
		self assert: typeChecker errors second selector key equals: #factorial ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 7:41:20 pm (UTC)'!
test09MethodThatSignalsAnExceptionWhenRunDoesNotGenerateIssues

	self typeCheckWithSelector: #methodInstanceNotIndexable andAssert: [ :typeChecker :methodChecked |
		self deny: typeChecker hasIssues ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 7:41:20 pm (UTC)'!
test10_1TypeCheckingAgainDoesNotRepeatTheIssues

	| typeChecker |

	typeChecker := MethodTypeCheckerDragon for: TypeCheckerDragonTestMethods >> #methodWithMessageNotUnderstood.
	typeChecker value; value.

	self assert: typeChecker issues size equals: 1! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:34:48 pm (UTC)'!
test10MessageSentToTheResultOfAMethodWithNoReturnTypesGeneratesAnAlert

	self typeCheckWithSelector: #methodWithMessageWithNoReturnTypes andAssert: [ :typeChecker :methodChecked | | alert |
		self assert: typeChecker warnings isEmpty.
		self assert: typeChecker alerts size equals: 1.
		alert := typeChecker alerts anyOne.
		self assert: alert compiledMethod equals: methodChecked.
		self assert: alert receiver selector key equals: #methodSumsNumber:anotherNumber:.
		self assert: alert selector key equals: #factorial ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:34:48 pm (UTC)'!
test11MethodWithCollectionItemsGeneratesAnAlertForTheBlockArgument

	self performMethodWithSelector: #methodWithCollectionWithNoTypeError typeCheckAndAssert: [ :typeChecker :methodChecked | | alert |
		self assert: typeChecker issues size equals: 1.
		alert := typeChecker alerts anyOne.
		self
			assert: alert problemDescription
			equals: TypeCheckingDragonIncompleteInformation noTypesCollectedDescription.
		self assert: alert receiver key equals: 'item'.
		self assert: alert selector key equals: #factorial ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:40:52 pm (UTC)'!
test12MethodWithVariableWithManyTypesGeneratesAnErrorNamingEachUnsupportedType

	self performMethodWithSelector: #methodWithVariableWithManyTypes typeCheckAndAssert: [ :typeChecker :methodChecked | | error |
		self assert: typeChecker issues size equals: 1.
		error := typeChecker errors anyOne.
		self assert: error receiver key equals: 'v1'.
		self assert: error selector key equals: #factorial.
		self
			assert: error problemDescription
			equals: '#factorial not implemented in OrderedCollection and String'.
		self assert: error notImplementedTypes size equals: 2.
		self assert: error notImplementedTypes includes: String.
		self assert: error notImplementedTypes includes: OrderedCollection ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:40:52 pm (UTC)'!
test13TypeCastIfTrueCorrectlyAppliesCastedType

	self
		performMethodWithClass: TypesWithContextAppliersTestMethods
		andSelector: #typeCastIfTrue
		typeCheckAndAssert: [ :typeChecker :methodChecked | self deny: typeChecker hasIssues ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:40:53 pm (UTC)'!
test14TypeCastIfFalseReturnsAllTypesButRejected

	self
		performMethodWithClass: TypesWithContextAppliersTestMethods
		andSelector: #typeCastIfFalse
		typeCheckAndAssert: [ :typeChecker :methodChecked | self deny: typeChecker hasIssues ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:40:53 pm (UTC)'!
test15TypeCastIfTrueIfFalseCorrectlyAppliesAndRejectsCastedType

	#(#typeCastIfTrueIfFalse #typeCastIfFalseIfTrue) do: [ :aSelector |
		self
			performMethodWithClass: TypesWithContextAppliersTestMethods
			andSelector: aSelector
			typeCheckAndAssert: [ :typeChecker :methodChecked | self deny: typeChecker hasIssues ] ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:40:53 pm (UTC)'!
test16TypeCastNestedRejectionsRejectsEachLevelCastedType

	self
		performMethodWithClass: TypesWithContextAppliersTestMethods
		andSelector: #typeCastIfFalseNested
		typeCheckAndAssert: [ :typeChecker :methodChecked | self deny: typeChecker hasIssues ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:40:53 pm (UTC)'!
test17TypeCastManyVariablesNestedRejectionsRejectsEachLevelCastedTypeForEachVariable

	self
		performMethodWithClass: TypesWithContextAppliersTestMethods
		andSelector: #typeCastIfTrueIfFalseNestedManyVariables
		typeCheckAndAssert: [ :typeChecker :methodChecked | self deny: typeChecker hasIssues ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:40:53 pm (UTC)'!
test18GuardClauseWithReturnRejectsTheTypeInTheMessagesThatFollow

	self
		performMethodWithClass: TypesWithContextAppliersTestMethods
		andSelector: #ifNilMessageWithReturn
		typeCheckAndAssert: [ :typeChecker :methodChecked | self deny: typeChecker hasIssues ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:40:53 pm (UTC)'!
test19BlockOfConjunctionIsTypeCheckedInTheContextOfTheConditionBeforeIt

	self
		performMethodWithClass: TypesWithContextAppliersTestMethods
		andSelector: #conjunctionWithNotNil
		typeCheckAndAssert: [ :typeChecker :methodChecked | self deny: typeChecker hasIssues ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:40:53 pm (UTC)'!
test20BlockOfDisjunctionIsTypeCheckedInTheContextOfTheConditionBeforeItRejected

	self
		performMethodWithClass: TypesWithContextAppliersTestMethods
		andSelector: #disjunctionWithIsNil
		typeCheckAndAssert: [ :typeChecker :methodChecked | self deny: typeChecker hasIssues ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:40:53 pm (UTC)'!
test21MessageSentToTheResultOfOneSentToACastedVariableGeneratesNoWarning

	self
		performMethodWithSelector: #methodWithMessageSentToTheResultOfOneSentToACastedVariable
		typeCheckAndAssert: [ :typeChecker :methodChecked | self deny: typeChecker hasIssues ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:40:53 pm (UTC)'!
test22MessagesOfACascadeAreTypeChecked

	self typeCheckWithSelector: #methodWithMessageNotUnderstoodInCascade andAssert: [ :typeChecker :methodChecked | | error |
		self assert: typeChecker issues size equals: 1.
		error := typeChecker errors anyOne.
		self assert: error problemDescription equals: '#not not implemented in String'.
		self assert: error receiver key equals: 'false'.
		self assert: error selector key equals: #not ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 8:40:53 pm (UTC)'!
test23IfNotNilInACascadeIsTypeCheckedRejectingNil

	self
		performMethodWithClass: TypesWithContextAppliersTestMethods
		andSelector: #ifNotNilMessageInCascade
		typeCheckAndAssert: [ :typeChecker :methodChecked | self deny: typeChecker hasIssues ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:14:07 pm (UTC)'!
test24ArgumentOfIfNotNilThatIsNotABlockIsTypeCheckedWithNil

	self performMethodWithSelector: #methodWithIfNotNilWithoutBlock typeCheckAndAssert: [ :typeChecker :methodChecked |
		self assert: typeChecker errors size equals: 1.
		self
			assert: typeChecker errors anyOne problemDescription
			equals: '#+ not implemented in UndefinedObject' ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:34:48 pm (UTC)'!
test25UnaryMessageAnsweredWithALiteralBooleanIsTypeCheckedAsATypeTest

	self
		performMethodWithClass: TypesWithContextAppliersTestMethods
		andSelector: #unaryMessageAnsweredWithALiteralBoolean
		typeCheckAndAssert: [ :typeChecker :methodChecked | self deny: typeChecker hasIssues ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:38:43 pm (UTC)'!
test26IssueOfAMessageSendKnowsTheSourceCodeRangeOfTheMessage

	self typeCheckWithSelector: #methodWithMessageNotUnderstood andAssert: [ :typeChecker :methodChecked | | range |
		range := typeChecker errors anyOne sourceCodeRange first.
		self assert: (methodChecked sourceCode copyFrom: range first to: range last) equals: 'not' ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
test27IssueOfAMethodNotAnnotatingTypesHasNoSourceCodeRange

	| issue |

	issue := MethodNotAnnotatingTypesIssue for: TypeCheckerDragonTestMethods >> #methodTypedCorrectlyEnableTyping.

	self assert: issue sourceCodeRange isEmpty! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
test28IssueKnowsTheReferenceOfItsMethod

	self typeCheckWithSelector: #methodWithMessageNotUnderstood andAssert: [ :typeChecker :methodChecked |
		self assert: typeChecker errors anyOne methodReference equals: methodChecked asMethodReference ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
test29ErrorIsDisplayedWithItsKindAndItsDescription

	self typeCheckWithSelector: #methodWithMessageNotUnderstood andAssert: [ :typeChecker :methodChecked |
		self
			assert: typeChecker errors anyOne displayStringOrText
			equals: 'Error: #not not implemented in String' ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
test30WarningIsDisplayedWithItsKindAndItsDescription

	self typeCheckWithSelector: #methodWithMessageNestedNotUnderstoodOnReceiver andAssert: [ :typeChecker :methodChecked |
		self
			assert: typeChecker warnings anyOne displayStringOrText
			equals: 'Warning: Can not deduce receiver''s type because: #not not implemented in String' ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
test31AlertIsDisplayedWithItsKindAndItsDescription

	self typeCheckWithSelector: #methodWithReceiverWithNoTypes andAssert: [ :typeChecker :methodChecked |
		self
			assert: typeChecker alerts anyOne displayStringOrText
			equals: 'Alert: No type information on receiver collected' ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
test32IssueOfAMethodNotAnnotatingTypesIsDisplayedAsAnAlert

	| issue |

	issue := MethodNotAnnotatingTypesIssue for: TypeCheckerDragonTestMethods >> #methodTypedCorrectlyEnableTyping.

	self assert: issue displayStringOrText equals: 'Alert: Method is not annotating types'! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
test33ErrorsAndWarningsAreListedAsMethodReferences

	self typeCheckWithSelector: #methodWithMessageNestedNotUnderstoodOnReceiver andAssert: [ :typeChecker :methodChecked | | listed |
		listed := typeChecker errorsAndWarningsAsMethodReferencesWithAlerts: false.
		self
			assert: (listed collect: [ :aMethodReference | aMethodReference displayStringOrText ]) asArray
			equals: #('Error: #not not implemented in String' 'Warning: Can not deduce receiver''s type because: #not not implemented in String') ]! !

!MethodTypeCheckerDragonTest methodsFor: 'tests' stamp: 'HAW 30/Dec/2026, 9:37:53 pm (UTC)'!
test34AlertsAreListedAsMethodReferencesWhenAsked

	self typeCheckWithSelector: #methodWithReceiverWithNoTypes andAssert: [ :typeChecker :methodChecked | | listed |
		self assert: (typeChecker errorsAndWarningsAsMethodReferencesWithAlerts: false) isEmpty.
		listed := typeChecker errorsAndWarningsAsMethodReferencesWithAlerts: true.
		self
			assert: (listed collect: [ :aMethodReference | aMethodReference displayStringOrText ]) asArray
			equals: #('Alert: No type information on receiver collected') ]! !

!MethodTypeCheckerDragonTest methodsFor: 'setUp/tearDown' stamp: 'HAW 30/Dec/2026, 7:41:20 pm (UTC)'!
setUp

	"A test removes the type information of the first method, and the second one must have no return types."

	(TypeCheckerDragonTestMethods >> #methodTypedCorrectlyEnableTyping) initializeTypeInformation.
	(TypeCheckerDragonTestMethods >> #methodSumsNumber:anotherNumber:) initializeTypeInformation! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:17:40 am (UTC)'!
README

	"The tests names in some cases only talk about the setup and not the assertion
	because if not they would be to long to read and understand - Hernan"! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:41:39 am (UTC)'!
test_Browser_ArrayWithArrayAndOtherObjects

	self
		assertEntriesWhenBrowsing: 'm1 1 < {{1 yourself} value. 2} '
		areUnaryAndBinarySelectorsOf: Array
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:38:21 am (UTC)'!
test_Browser_BinaryAndArray

	self
		assertEntriesWhenBrowsing: 'm1 1 < {1 yourself} '
		areUnaryAndBinarySelectorsOf: Array
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:41:34 am (UTC)'!
test_Browser_BinaryAndArrayOfArray

	self
		assertEntriesWhenBrowsing: 'm1 1 < {{1 yourself}} '
		areUnaryAndBinarySelectorsOf: Array
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:41:30 am (UTC)'!
test_Browser_BinaryAndArrayWithManyElements

	self
		assertEntriesWhenBrowsing: 'm1 1 < {1 yourself. 2} '
		areUnaryAndBinarySelectorsOf: Array
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:41:25 am (UTC)'!
test_Browser_BinaryAndBinaryInParenthesis

	self
		assertEntriesWhenBrowsing: 'm1 1 < (1^1) '
		areUnaryAndBinarySelectorsOf: SmallInteger ! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:41:20 am (UTC)'!
test_Browser_BinaryAndBlock

	self
		assertEntriesWhenBrowsing: 'm1 1 < [1 yourself] '
		areUnaryAndBinarySelectorsOf: BlockClosure
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:41:15 am (UTC)'!
test_Browser_BinaryAndBlockOfBlock

	self
		assertEntriesWhenBrowsing: 'm1 1 < [[1 yourself]] '
		areUnaryAndBinarySelectorsOf: BlockClosure
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:41:11 am (UTC)'!
test_Browser_BinaryAndBlockOfEvaluatedBlock

	self
		assertEntriesWhenBrowsing: 'm1 1 < [[1 yourself] value ] '
		areUnaryAndBinarySelectorsOf: BlockClosure
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:41:07 am (UTC)'!
test_Browser_BinaryAndExpresionInParenthesis

	self
		assertEntriesWhenBrowsing: 'm1 1 < (1 yourself) '
		areUnaryAndBinarySelectorsOf: SmallInteger
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:41:01 am (UTC)'!
test_Browser_BinaryAndLiteralArray

	self
		assertEntriesWhenBrowsing: 'm1 1 < #(1) '
		areUnaryAndBinarySelectorsOf: Array
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:40:56 am (UTC)'!
test_Browser_BinaryAndMoreThanOneUnaryAfterExpresionInParenthesis

	self
		assertEntriesWhenBrowsing: 'm1 1 < (1 yourself) yourself yourself '
		areUnaryAndBinarySelectorsOf: SmallInteger
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:40:52 am (UTC)'!
test_Browser_BinaryAndOneUnaryAfterBlock

	self
		assertEntriesWhenBrowsing: 'm1 1 < [1 yourself] yourself '
		areUnaryAndBinarySelectorsOf: BlockClosure
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:40:47 am (UTC)'!
test_Browser_BinaryAndOneUnaryAfterBrace

	self
		assertEntriesWhenBrowsing: 'm1 1 < {1 yourself} yourself '
		areUnaryAndBinarySelectorsOf: Array
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:40:42 am (UTC)'!
test_Browser_BinaryAndOneUnaryAfterCharacter

	self
		assertEntriesWhenBrowsing: 'm1 1 < $a yourself '
		areUnaryAndBinarySelectorsOf: Character
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:40:37 am (UTC)'!
test_Browser_BinaryAndOneUnaryAfterLiteralArray

	self
		assertEntriesWhenBrowsing: 'm1 1 < #(1 2) yourself '
		areUnaryAndBinarySelectorsOf: Array
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:40:33 am (UTC)'!
test_Browser_BinaryAndOneUnaryAfterStringSymbol

	self
		assertEntriesWhenBrowsing: 'm1 1 < #''a'' yourself '
		areUnaryAndBinarySelectorsOf: Symbol
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:40:29 am (UTC)'!
test_Browser_BinaryAndOneUnaryAfterSymbol

	self
		assertEntriesWhenBrowsing: 'm1 1 < #xx yourself '
		areUnaryAndBinarySelectorsOf: Symbol
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:38:29 am (UTC)'!
test_Browser_BinaryAndUnaryInProtoObject

	classToBrowse := ProtoObject.
	self
		assertEntriesWhenBrowsing: 'm1 1 < self initialize '
		areUnaryAndBinarySelectorsOf: ProtoObject.
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:40:23 am (UTC)'!
test_Browser_BinaryAndUncompleteKeywordAfterParenthesis

	self
		assertEntriesWhenBrowsing: 'm1 1 < (1 yourself) o'
		areUnaryAndBinarySelectorsOf: SmallInteger
		beginningWith: 'o'
! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:40:18 am (UTC)'!
test_Browser_BinaryAndUncompleteKeywordAfterUnary

	self
		assertEntriesWhenBrowsing: 'm1 1 < 1 yourself o'
		areUnaryAndBinarySelectorsOf: SmallInteger
		beginningWith: 'o'
! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:40:14 am (UTC)'!
test_Browser_BinaryAndUncompleteMessageAfterUnary

	self
		assertEntriesWhenBrowsing: 'm1 1 < 1 yourself an'
		areUnaryAndBinarySelectorsOf: SmallInteger
		beginningWith: 'an'
! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 4:21:49 pm (UTC)'!
test_Browser_BinaryAndUnrelatedClasses_OffersTheirCommonUnaryAndBinarySelectorsFirst

	| unrelatedClasses commonSelectors |

	unrelatedClasses := { SmallInteger. String }.
	self instanceVariable1HasHeld: unrelatedClasses.
	commonSelectors := (LiveType for: unrelatedClasses) selectors reject: [ :aSelector | aSelector isKeyword ].

	self
		assertEntriesOf: (self autocompleteEntriesBrowsing: 'm1 1 < instanceVariable1 ')
		beginWithCommonSelectors: commonSelectors! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:40:09 am (UTC)'!
test_Browser_BinaryInParenthesis

	self
		assertEntriesWhenBrowsing: 'm1 (1<1) '
		areSelectorsOfAll: {True. False. }! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 4:31:28 pm (UTC)'!
test_Browser_BinaryMessageReturningNil_IgnoresNilInItsKeywordSelectors

	classToBrowse := self class.
	self => true; => false; => nil.

	self
		assertEntriesWhenBrowsing: 'm1 self => 1 '
		areUnaryAndBinarySelectorsOf: SmallInteger! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 10:39:37 pm (UTC)'!
test_Browser_BinaryMessageReturningUnrelatedClasses_OffersTheirCommonKeywordSelectors

	| commonKeywordSelectors completer |

	classToBrowse := self class.
	self ==> 1; ==> 'hello'.
	commonKeywordSelectors := (LiveType for: { SmallInteger. String }) selectors select: [ :aSelector | aSelector isKeyword ].

	completer := self autocompleteEntriesBrowsing: 'm1 self ==> 1 '.

	self assert: (completer entries includesAllOf: commonKeywordSelectors)! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:40:04 am (UTC)'!
test_Browser_BinaryWithMoreThanOneUnary

	self
		assertEntriesWhenBrowsing: 'm1 1 < 1 yourself yourself '
		areUnaryAndBinarySelectorsOf: SmallInteger
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:38:03 am (UTC)'!
test_Browser_BinaryWithOneUnary

	self
		assertEntriesWhenBrowsing: 'm1 1 < 1 yourself '
		areUnaryAndBinarySelectorsOf: SmallInteger
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 4:22:40 pm (UTC)'!
test_Browser_ClassAndNil_OffersTheSelectorsOfTheClass

	self instanceVariable1HasHeld: { True. UndefinedObject }.

	self
		assertEntriesWhenBrowsing: 'm1 instanceVariable1 '
		areSelectorsOf: True! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 4:22:28 pm (UTC)'!
test_Browser_ClassOutsideTheHierarchyOfObject_OffersTheSelectorsOfProtoObject

	self instanceVariable1HasHeld: { ProtoObject. SmallInteger }.

	self
		assert: (self autocompleteEntriesBrowsing: 'm1 instanceVariable1 ') entries asArray
		equals: ProtoObject selectors asArray sort! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:39:59 am (UTC)'!
test_Browser_ClosedAndUnclosedParenthesis

	self
		assertEntriesWhenBrowsing: 'm1 ((1 yourself) '
		areSelectorsOf: SmallInteger ! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:39:53 am (UTC)'!
test_Browser_ExpressionInManyParenthesis

	self
		assertEntriesWhenBrowsing: 'm1 ((1 yourself)) '
		areSelectorsOf: SmallInteger ! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:39:47 am (UTC)'!
test_Browser_ExpressionWithMoreThanOneParenthesis

	self
		assertEntriesWhenBrowsing: 'm1 1 < ((1 yourself)) '
		areUnaryAndBinarySelectorsOf: SmallInteger
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:39:39 am (UTC)'!
test_Browser_LFBeforeParenthesis

	self
		assertEntriesWhenBrowsing: 'm1 (1 yourself
		 ) '
		areSelectorsOf: SmallInteger
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 4:22:16 pm (UTC)'!
test_Browser_MessageSendReturningUnrelatedClasses_OffersTheirCommonSelectorsFirst

	classToBrowse := self class.
	self answer: 1; answer: 'hello'.

	self
		assertEntriesOf: (self autocompleteEntriesBrowsing: 'm1 (self answer: 1) ')
		beginWithCommonSelectors: (LiveType for: { SmallInteger. String }) selectors! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 4:23:58 pm (UTC)'!
test_Browser_OnlyNil_OffersTheSameAsNil

	self instanceVariable1HasHeld: { UndefinedObject }.

	self
		assert: (self autocompleteEntriesBrowsing: 'm1 instanceVariable1 ') entries
		equals: (self autocompleteEntriesBrowsing: 'm1 nil ') entries! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 4:21:05 pm (UTC)'!
test_Browser_RelatedClasses_OffersTheSelectorsOfAll

	self instanceVariable1HasHeld: { True. False }.

	self
		assertEntriesWhenBrowsing: 'm1 instanceVariable1 '
		areSelectorsOfAll: { True. False }! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:39:33 am (UTC)'!
test_Browser_SpaceBeforeParenthesis

	self
		assertEntriesWhenBrowsing: 'm1 (1 yourself ) '
		areSelectorsOf: SmallInteger
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:39:28 am (UTC)'!
test_Browser_UnaryAfterExpresionInParenthesis

	self
		assertEntriesWhenBrowsing: 'm1 1 < (1 yourself) yourself '
		areUnaryAndBinarySelectorsOf: SmallInteger
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:39:24 am (UTC)'!
test_Browser_UnclosedArrayAfterClosedArray

	self
		assertEntriesWhenBrowsing: 'm1 {{1} '
		areSelectorsOf: Array ! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:39:14 am (UTC)'!
test_Browser_UnclosedBlockAfterBlock

	self
		assertEntriesWhenBrowsing: 'm1 [[1] '
		areSelectorsOf: BlockClosure ! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:39:06 am (UTC)'!
test_Browser_UnclosedDoubleParenthesis

	self
		assertEntriesWhenBrowsing: 'm1 ((1 yourself '
		areSelectorsOf: SmallInteger ! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 4:21:22 pm (UTC)'!
test_Browser_UnrelatedClasses_OffersTheirCommonSelectorsFirst

	| unrelatedClasses |

	unrelatedClasses := { SmallInteger. String }.
	self instanceVariable1HasHeld: unrelatedClasses.

	self
		assertEntriesOf: (self autocompleteEntriesBrowsing: 'm1 instanceVariable1 ')
		beginWithCommonSelectors: (LiveType for: unrelatedClasses) selectors! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 4:23:43 pm (UTC)'!
test_Browser_UnrelatedClassesAndNil_IgnoresNilInTheirCommonSelectors

	self instanceVariable1HasHeld: { SmallInteger. String. UndefinedObject }.

	self
		assertEntriesOf: (self autocompleteEntriesBrowsing: 'm1 instanceVariable1 ')
		beginWithCommonSelectors: (LiveType for: { SmallInteger. String }) selectors! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 20/Dec/2026, 4:21:35 pm (UTC)'!
test_Browser_UnrelatedClassesAndPrefix_OffersTheirCommonSelectorsBeginningWithIt

	| unrelatedClasses commonSelectors |

	unrelatedClasses := { SmallInteger. String }.
	self instanceVariable1HasHeld: unrelatedClasses.
	commonSelectors := (LiveType for: unrelatedClasses) selectors select: [ :aSelector | aSelector beginsWith: 'as' ].

	self
		assertEntriesOf: (self autocompleteEntriesBrowsing: 'm1 instanceVariable1 as')
		beginWithCommonSelectors: commonSelectors! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:38:36 am (UTC)'!
test_Browser_selfInProtoObject

	classToBrowse := ProtoObject.
	self
		assertEntriesWhenBrowsing: 'm1 self initialize '
		areSelectorsOf: ProtoObject .
! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:39:01 am (UTC)'!
test_Workspace_ExpresionInParenthesis

	self
		assertEntriesForWorkspaceWith: '(1) '
		binding: 'x'
		to: 1
		areSelectorsOf: SmallInteger.! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:38:50 am (UTC)'!
test_Workspace_MoreThanOneUnaryMessage

	self
		assertEntriesForWorkspaceWith: '1 yourself yourself '
		binding: 'x'
		to: 1
		areSelectorsOf: SmallInteger.! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:38:43 am (UTC)'!
test_Workspace_OnlyRightParenthesis

	self
		shouldnt: [
			self
				autocompleteEntriesForWorkspaceWith: ') '
				binding: 'x'
				to: 1 ]
		raise: Error! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 3/May/2020, 12:08:05 am (UTC)'!
test003_AutocompletesMessagesFor_Super_WithSelectorsForUnknownClassesWhenTheBrowsedClassDoesNotHaveASuperclass

	self browseClass: ProtoObject.

	self assertEntriesAreSelectorsOfUnknownClassesWhenBrowsing: 'm1 super '.
	self
		assertEntriesWhenBrowsing: 'm1 1 < super '
		areUnaryAndBinarySelectorsOf: nil.! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:42:33 am (UTC)'!
test012_AutocompletesMessagesFor_InstanceVariables

	(self class typeInfoOfInstanceVariableNamed: 'instanceVariable1') removeAllTypes.
	super test012_AutocompletesMessagesFor_InstanceVariables! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 3/May/2020, 12:25:12 am (UTC)'!
test012_AutocompletesMessagesFor_InstanceVariables_WithSelectorsOfInstVarTypes

	(self class typeInfoOfInstanceVariableNamed: 'instanceVariable1') removeAllTypes.
	instanceVariable1 := 1.

	self
		assertEntriesWhenBrowsing: 'm1 instanceVariable1 '
		areSelectorsOf: SmallInteger.

	self
		assertEntriesWhenBrowsing: 'm1 1 < instanceVariable1 '
		areUnaryAndBinarySelectorsOf: SmallInteger.
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 3/May/2020, 12:40:33 am (UTC)'!
test014_AutocompletesMessagesFor_TemporaryVariables_WithSelectorsOfTempVarTypes

	classToBrowse := self class.
	self methodWithTempVar.
	self
		assertEntriesWhenBrowsingMethod: self class >> #methodWithTempVar
		areSelectorsOf: SmallInteger.

	self methodWithBinaryMessageSendAndTempVar.
	self
		assertEntriesWhenBrowsingMethod: self class >> #methodWithBinaryMessageSendAndTempVar
		areUnaryAndBinarySelectorsOf: SmallInteger.

	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:43:31 am (UTC)'!
test023_AutocompletingMessagesFor_UnaryMessages

	classToBrowse := self class.
	self assertEntriesWhenBrowsing: 'm1 self class ' areSelectorsOf: self class class.
	self assertEntriesWhenBrowsing: 'm1 1 < self class ' areUnaryAndBinarySelectorsOf: self class class.

	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:44:50 am (UTC)'!
test024_AutocompletingMessagesFor_RightParenthesis

	self assertEntriesWhenBrowsing: 'm1 (1) ' areSelectorsOf: SmallInteger.
	self assertEntriesWhenBrowsing: 'm1 1 + (1 ' areSelectorsOf: SmallInteger.

	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'tests' stamp: 'HAW 7/May/2020, 2:45:10 am (UTC)'!
test026_AutocompletingMessagesFor_Cascade

	classToBrowse := self class.
	self
		assertEntriesWhenBrowsing: 'm1 self class; '
		areSelectorsOf: self class
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'test objects' stamp: 'HAW 20/Dec/2026, 10:39:37 pm (UTC)'!
==> anObject

	^anObject! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'test objects' stamp: 'HAW 20/Dec/2026, 4:31:28 pm (UTC)'!
=> anObject

	^anObject! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'test objects' stamp: 'HAW 20/Dec/2026, 4:22:16 pm (UTC)'!
answer: anObject

	^anObject! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'test objects' stamp: 'HAW 2/May/2020, 11:19:07 pm (UTC)'!
binaryMessageSendReturnTypes

	^ Boolean withAllSubclasses! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'test objects' stamp: 'HAW 20/Dec/2026, 4:21:05 pm (UTC)'!
instanceVariable1HasHeld: aCollectionOfClasses

	| typeInfo |

	typeInfo := self class typeInfoOfInstanceVariableNamed: 'instanceVariable1'.
	typeInfo removeAllTypes.
	aCollectionOfClasses do: [ :aClass | typeInfo addType: aClass ]! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'test objects' stamp: 'HAW 3/May/2020, 4:58:19 am (UTC)'!
methodWithBinaryMessageSendAndTempVar
	"space at the end is important - Hernan"
	|a|
	a := 1.
	1 < a ! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'test objects' stamp: 'HAW 3/May/2020, 4:58:25 am (UTC)'!
methodWithTempVar
	"space at the end is important - Hernan"
	|a|
	a := 1.
	a ! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'assertions' stamp: 'HAW 3/May/2020, 12:10:54 am (UTC)'!
assertEntriesOf: aCompleter areUnaryAndBinarySelectorsOf: aClass

	| classes |

	classes := self binaryMessageSendReturnTypes.
	aClass ifNotNil: [ classes add: aClass ].

	self
		assert: aCompleter
		analizedSelectorsFrom: classes
		canShowDocumentation: true
		detectedPossibleInvalidSelector: #()
		suggested: (self using: aCompleter addUnaryAndBinarySelectorsOf: aClass).
	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'assertions' stamp: 'HAW 7/May/2020, 2:08:48 am (UTC)'!
assertEntriesOf: aCompleter areUnaryAndBinarySelectorsOf: class beginningWith: aPrefix

	| suggested classes |

	classes := self binaryMessageSendReturnTypes.
	suggested := classes
		inject: Set new
		into: [ :suggestedCollector :aClass |
			suggestedCollector
				addAll: (aClass allSelectors select: [ :aSelector | aSelector isKeyword and: [ aSelector beginsWith: aPrefix ]]);
				yourself ].

	class ifNotNil: [
		classes add: class.
		suggested addAll:
			(class allSelectors select: [ :aSelector | (aSelector isUnary or: [ aSelector isInfix ]) and: [ aSelector beginsWith: aPrefix ]])].

	self
		assert: aCompleter
		analizedSelectorsFrom: classes
		canShowDocumentation: true
		detectedPossibleInvalidSelector: #()
		suggested: suggested.! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'assertions' stamp: 'HAW 20/Dec/2026, 4:36:47 pm (UTC)'!
assertEntriesOf: aCompleter beginWithCommonSelectors: commonSelectors

	| expectedFirstEntries |

	expectedFirstEntries := OrderedCollection with: LiveTypingSmalltalkCompleter commonSelectorsEntry.
	expectedFirstEntries addAll: commonSelectors asSortedCollection.

	self
		assert: (aCompleter entries first: expectedFirstEntries size) asArray
		equals: expectedFirstEntries asArray! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'assertions' stamp: 'HAW 7/May/2020, 2:09:06 am (UTC)'!
assertEntriesWhenBrowsing: sourceCode areUnaryAndBinarySelectorsOf: aClass beginningWith: aPrefix

	self
		assertEntriesOf: (self autocompleteEntriesBrowsing: sourceCode)
		areUnaryAndBinarySelectorsOf: aClass
		beginningWith: aPrefix

	! !

!LiveTypingSmalltalkCompleterTest methodsFor: 'assertions' stamp: 'HAW 3/May/2020, 12:00:51 am (UTC)'!
using: aCompleter addUnaryAndBinarySelectorsOf: aClass

	| entries classes |

	entries := super using: aCompleter addUnaryAndBinarySelectorsOf: aClass.

	classes := self binaryMessageSendReturnTypes.
	classes add: Object; add: ProtoObject.

	classes do: [ :aBooleanClass |
		entries addAll: (aBooleanClass selectors select: [ :aSelector | aSelector isKeyword ]) ].

	^entries
		! !

!LiveTypingSmalltalkCompleterTest class methodsFor: 'testing' stamp: 'HAW 2/May/2020, 8:04:06 pm (UTC)'!
isAbstract

	^false! !

!ProtoObject class methodsFor: '*LiveTyping-private' stamp: 'HAW 19/Jul/2019, 8:22:29 pm (UTC)'!
createMethodReturnRawTypesOf: aCompiledMethod

	^aCompiledMethod selector = #==
		ifTrue: [ nil ]
		ifFalse: [ super createMethodReturnRawTypesOf: aCompiledMethod ]! !

!ProtoObject class methodsFor: '*LiveTyping-private' stamp: 'HAW 19/Jul/2019, 8:24:11 pm (UTC)'!
createMethodReturnTypeInfoOf: aMethod

	^aMethod selector = #==
		ifTrue: [ ReturnTypeInfo of: aMethod are:`{True. False.}` ]
		ifFalse: [ super createMethodReturnTypeInfoOf: aMethod ]! !

!Object class methodsFor: '*LiveTyping' stamp: 'HAW 19/Jul/2019, 9:09:06 pm (UTC)'!
createMethodReturnRawTypesOf: aMethod

	^ (#(class at: copy shallowCopy) includes: aMethod selector)
		ifTrue: [ nil ]
		ifFalse: [ super createMethodReturnRawTypesOf: aMethod ]
! !

!Object class methodsFor: '*LiveTyping' stamp: 'HAW 19/Jul/2019, 9:08:53 pm (UTC)'!
createMethodReturnTypeInfoOf: aMethod

	aMethod selector = #class ifTrue: [ ^ReturnTypeInfo of: aMethod are: `{ ClassType new }` ].
	aMethod selector = #at: ifTrue: [ ^ReturnTypeInfo of: aMethod are: `{ Object }` ].
	(#(copy shallowCopy) includes: aMethod selector) ifTrue: [ ^ReturnTypeInfo of: aMethod are: `{ SelfType new}` ].

	^super createMethodReturnTypeInfoOf: aMethod
! !

!ParseNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 5:09:23 pm (UTC)'!
asLogicalOperand

	^self! !

!ParseNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 6:19:38 pm (UTC)'!
evaluatesToSameObjectAs: aVariableNode

	^self isSameAs: aVariableNode! !

!ParseNode methodsFor: '*LiveTyping' stamp: 'HAW 27/Nov/2018, 8:56:18 am (UTC)'!
identifierPrintString

	^String streamContents: [ :stream | self printOn: stream indent: 0 ]! !

!ParseNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 5:56:21 pm (UTC)'!
isBlockThatAlwaysReturns

	^false! !

!ParseNode methodsFor: '*LiveTyping' stamp: 'HAW 9/Aug/2019, 11:27:21 pm (UTC)'!
isNotNil

	^false! !

!ParseNode methodsFor: '*LiveTyping' stamp: 'HAW 10/Aug/2019, 8:27:04 pm (UTC)'!
isSameAs: aParseNode

	"I had to create this message because originalReceiver is MessageNode is a copy of the receiver (I don't
	undertand why it makes a copy but I can not change that, it is too risky) and it cascade messages I have
	to use the originalReceiver to get the receiver of the message. So this message has to be reimplemented
	in those nodes that are the same no matter if they are a copy. See LeafNode for example - Hernan"
	^self = aParseNode ! !

!ParseNode methodsFor: '*LiveTyping' stamp: 'HAW 17/Dec/2026, 9:09:16 pm (UTC)'!
liveTypeIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	^LiveType for: (self typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons)! !

!ParseNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 6:16:08 pm (UTC)'!
liveTypeIn: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons within: aContextApplier

	^aContextApplier
		liveTypeFor: self
		in: aCompiledMethod
		addingIncompleteTypeInfoTo: aCollectionOfReasons! !

!ParseNode methodsFor: '*LiveTyping' stamp: 'HAW 14/Dec/2018, 9:35:25 am (UTC)'!
nodeTypeAndIdentifierPrintString

	^String streamContents: [ :stream |
		stream
			nextPutAll: self nodeTypePrintString;
			space;
			nextPutAll: self identifierPrintString ]! !

!ParseNode methodsFor: '*LiveTyping' stamp: 'HAW 14/Dec/2018, 9:33:40 am (UTC)'!
nodeTypePrintString

	^''! !

!ParseNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 6:46:47 pm (UTC)'!
typeContextAfterEvaluatingIn: aContextApplier

	^aContextApplier! !

!ParseNode methodsFor: '*LiveTyping' stamp: 'HAW 3/Dec/2018, 2:41:46 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	self subclassResponsibility ! !

!ParseNode methodsFor: '*LiveTyping' stamp: 'HAW 21/Aug/2019, 5:20:02 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons castingWith: aTypeCastApplier

	^aTypeCastApplier applyTo: self with: (self typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons)! !

!Encoder methodsFor: '*LiveTyping' stamp: 'HAW 18/Aug/2019, 3:22:35 pm (UTC)'!
actualMessageSendKeywordAndParameterPositionsOfAll: compiledMethods
		at: aParameterIndex
		of: aSelector
		ifAbsent: absentBlock
		withPossibleMessageSends: shouldAddPossibleMessageSends
		using: aMethodNode

	^self
		withActualMessageSendsOfAll: compiledMethods
		do: [ :aMessageSendNode | aMessageSendNode keywordAndParameterPositionAt: aParameterIndex encodedWith: self ifAbsent: absentBlock ]
		ifAbsent: absentBlock
		withPossibleMessageSends: shouldAddPossibleMessageSends
		sortingWith: [ :left :right | left first <= right first ]
		using: aMethodNode ! !

!Encoder methodsFor: '*LiveTyping' stamp: 'HAW 18/Aug/2019, 2:12:39 am (UTC)'!
actualMessageSendKeywordPositionsOfAll: compiledMethods at: aKeywordIndex ifAbsent: absentBlock withPossibleMessageSends: shouldAddPossibleMessageSends using: aMethodNode

	^self
		withActualMessageSendsOfAll: compiledMethods
		do: [ :aMessageSendNode | (aMessageSendNode keywordPositionAt: aKeywordIndex) first ]
		ifAbsent: absentBlock
		withPossibleMessageSends: shouldAddPossibleMessageSends
		sortingWith: [ :left :right | left <= right ]
		using: aMethodNode
! !

!Encoder methodsFor: '*LiveTyping' stamp: 'HAW 18/Aug/2019, 2:19:13 am (UTC)'!
actualMessageSendLastPositionsOfAll: compiledMethods ifAbsent: absentBlock withPossibleMessageSends: shouldAddPossibleMessageSends using: aMethodNode

	^self
		withActualMessageSendsOfAll: compiledMethods
		do: [ :aMessageSendNode | (sourceRanges at: aMessageSendNode) last ]
		ifAbsent: absentBlock
		withPossibleMessageSends: shouldAddPossibleMessageSends
		sortingWith: [ :left :right | left <= right ]
		using: aMethodNode ! !

!Encoder methodsFor: '*LiveTyping' stamp: 'HAW 16/Sep/2026, 11:25:12 am (UTC)'!
actualMessageSendNodesOfAll: compiledMethods ifAbsent: absentBlock withPossibleMessageSends: shouldAddPossibleMessageSends using: aMethodNode

	^self
		withActualMessageSendsOfAll: compiledMethods
		do: [ :aMessageSendNode | aMessageSendNode ]
		ifAbsent: absentBlock
		withPossibleMessageSends: shouldAddPossibleMessageSends
		sortingWith: [ :left :right |
			(completeSourceRanges at: left) anyOne first <= (completeSourceRanges at: right) anyOne first ]
		using: aMethodNode! !

!Encoder methodsFor: '*LiveTyping' stamp: 'HAW 14/Sep/2026, 9:06:31 pm (UTC)'!
actualMessageSendRangesOfAll: compiledMethods ifAbsent: absentBlock withPossibleMessageSends: shouldAddPossibleMessageSends using: aMethodNode

	^self
		withActualMessageSendsOfAll: compiledMethods
		do: [ :aMessageSendNode | (completeSourceRanges at: aMessageSendNode) anyOne ]
		ifAbsent: absentBlock
		withPossibleMessageSends: shouldAddPossibleMessageSends
		sortingWith: [ :left :right | left first <= right first ]
		using: aMethodNode! !

!Encoder methodsFor: '*LiveTyping' stamp: 'HAW 18/Aug/2019, 2:17:05 am (UTC)'!
actualMessageSendsSelectorPositionsOfAll: compiledMethods ifAbsent: absentBlock withPossibleMessageSends: shouldAddPossibleMessageSends using: aMethodNode

	^self
		withActualMessageSendsOfAll: compiledMethods
		do:  [ :aMessageSendNode | aMessageSendNode keywordRanges ]
		ifAbsent: absentBlock
		withPossibleMessageSends: shouldAddPossibleMessageSends
		sortingWith: [ :left :right | left first first < right first first ]
		using: aMethodNode.
! !

!Encoder methodsFor: '*LiveTyping' stamp: 'HAW 19/Dec/2018, 4:34:58 pm (UTC)'!
topParseNodeIncluding: aPosition ifAbsent: anAbsentBlock

	| biggestRangeSize nodeWithRangeAtPosition |

	biggestRangeSize := 0.
	nodeWithRangeAtPosition := nil.

	sourceRanges associationsDo: [ :nodeAtRange |
		self withRangesOf: nodeAtRange including: aPosition do: [ :aRange | | currentNodeRangeSize |
				currentNodeRangeSize := aRange size.
				currentNodeRangeSize > biggestRangeSize ifTrue: [
					biggestRangeSize := currentNodeRangeSize.
					nodeWithRangeAtPosition := nodeAtRange key -> aRange ]]].

	^ nodeWithRangeAtPosition ifNil: anAbsentBlock ifNotNil: [ nodeWithRangeAtPosition ]
			! !

!Encoder methodsFor: '*LiveTyping' stamp: 'HAW 18/Aug/2019, 3:22:46 pm (UTC)'!
withActualMessageSendsOfAll: compiledMethods
	do: aMessageSendNodeBlock
	ifAbsent: absentBlock
	withPossibleMessageSends: shouldAddPossibleMessageSends
	sortingWith: aSortBlock
	using: aMethodNode

	| ranges sortedRanges sendersCollector sender |

	sender := class>>selector.
	ranges := Set new.
	compiledMethods do: [ :aCompiledMethod |
		sendersCollector := sender actualSendersOf: aCompiledMethod using: aMethodNode.
		ranges addAll: (sendersCollector sureMessageSends collect: aMessageSendNodeBlock).
		shouldAddPossibleMessageSends ifTrue: [
			ranges addAll: (sendersCollector possibleMessageSends collect: [ :aPossibleMessageSend | aMessageSendNodeBlock value: aPossibleMessageSend key])]].

	ranges isEmpty ifTrue: [ ^absentBlock value ].
	sortedRanges := ranges asSortedCollection: aSortBlock.

	^sortedRanges ! !

!AssignmentNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 3:53:26 pm (UTC)'!
evaluatesToSameObjectAs: aVariableNode

	^(variable evaluatesToSameObjectAs: aVariableNode)
		or: [ value evaluatesToSameObjectAs: aVariableNode ]! !

!AssignmentNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 6:18:11 pm (UTC)'!
liveTypeIn: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons within: aContextApplier

	^value
		liveTypeIn: aCompiledMethod
		addingIncompleteTypeInfoTo: aCollectionOfReasons
		within: aContextApplier! !

!AssignmentNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 6:46:47 pm (UTC)'!
typeContextAfterEvaluatingIn: aContextApplier

	^value typeContextAfterEvaluatingIn: aContextApplier! !

!AssignmentNode methodsFor: '*LiveTyping' stamp: 'HAW 14/Mar/2019, 5:58:21 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	^value typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons ! !

!AssignmentNode methodsFor: '*LiveTyping' stamp: 'HAW 22/Aug/2019, 12:29:58 am (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons castingWith: aTypeCastApplier

	^value typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons castingWith: aTypeCastApplier
! !

!BacktickNode methodsFor: '*LiveTyping' stamp: 'HAW 22/Jun/2020, 6:45:04 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	"This for sure will compile the source code... it would be better to get the literal from the compiled method
	but theres is no way to map from here to the compiled method literals. To do it I would need to generate
	the code wich means to compile the source code anyway.
	It could also happen that the compiled method does not exist yet...
	Compiling the source code could signal an exception - Hernan"
	^self literalNode typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons
! !

!BraceNode methodsFor: '*LiveTyping' stamp: 'HAW 18/Jul/2019, 10:05:49 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	^{ Array }
	"elements
		inject: Set new
		addingAll: [ :aParseNode | aParseNode typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons ]"! !

!CascadeNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 6:18:11 pm (UTC)'!
liveTypeIn: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons within: aContextApplier

	^messages last
		liveTypeIn: aCompiledMethod
		addingIncompleteTypeInfoTo: aCollectionOfReasons
		within: aContextApplier! !

!CascadeNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 6:46:48 pm (UTC)'!
typeContextAfterEvaluatingIn: aContextApplier

	^messages
		inject: aContextApplier
		into: [ :aContextApplierSoFar :aMessageNode |
			aMessageNode typeContextAfterEvaluatingIn: aContextApplierSoFar ]! !

!CascadeNode methodsFor: '*LiveTyping' stamp: 'HAW 3/Apr/2019, 1:22:19 am (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	| lastMessage |

	lastMessage := messages last.
	lastMessage receiver: receiver.

	^[ lastMessage typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons ]
		ensure: [ lastMessage receiver: nil ]
	! !

!BlockNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 5:09:23 pm (UTC)'!
asLogicalOperand

	^statements last! !

!BlockNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 5:56:21 pm (UTC)'!
isBlockThatAlwaysReturns

	^self returns! !

!BlockNode methodsFor: '*LiveTyping' stamp: 'HAW 4/May/2020, 3:00:12 am (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	^`{ BlockClosure }`! !

!MethodNode methodsFor: '*LiveTyping' stamp: 'HAW 18/Aug/2019, 3:17:22 pm (UTC)'!
actualMessageSendKeywordAndParameterPositionsOfAll: compiledMethods at: aParameterIndex of: aSelector ifAbsent: absentBlock withPossibleMessageSends: shouldAddPossibleMessageSends

	^encoder
		actualMessageSendKeywordAndParameterPositionsOfAll: compiledMethods
		at: aParameterIndex
		of: aSelector
		ifAbsent: absentBlock
		withPossibleMessageSends: shouldAddPossibleMessageSends
		using: self

	! !

!MethodNode methodsFor: '*LiveTyping' stamp: 'HAW 1/Jan/2020, 10:54:42 pm (UTC)'!
actualMessageSendKeywordPositionsOfAll: compiledMethods at: aKeywordIndex ifAbsent: absentBlock withPossibleMessageSends: shouldAddPossibleMessageSends

	^encoder
		actualMessageSendKeywordPositionsOfAll: compiledMethods
		at: aKeywordIndex
		ifAbsent: absentBlock
		withPossibleMessageSends: shouldAddPossibleMessageSends
		using: self
! !

!MethodNode methodsFor: '*LiveTyping' stamp: 'HAW 1/Jan/2020, 10:54:52 pm (UTC)'!
actualMessageSendLastPositionsOfAll: compiledMethods ifAbsent: absentBlock withPossibleMessageSends: shouldAddPossibleMessageSends

	^encoder
		actualMessageSendLastPositionsOfAll: compiledMethods
		ifAbsent: absentBlock
		withPossibleMessageSends: shouldAddPossibleMessageSends
		using: self
! !

!MethodNode methodsFor: '*LiveTyping' stamp: 'HAW 16/Sep/2026, 11:25:12 am (UTC)'!
actualMessageSendNodesOfAll: compiledMethods ifAbsent: absentBlock withPossibleMessageSends: shouldAddPossibleMessageSends

	self completeSourceRanges.

	^encoder
		actualMessageSendNodesOfAll: compiledMethods
		ifAbsent: absentBlock
		withPossibleMessageSends: shouldAddPossibleMessageSends
		using: self! !

!MethodNode methodsFor: '*LiveTyping' stamp: 'HAW 14/Sep/2026, 9:06:31 pm (UTC)'!
actualMessageSendRangesOfAll: compiledMethods ifAbsent: absentBlock withPossibleMessageSends: shouldAddPossibleMessageSends

	self completeSourceRanges.

	^encoder
		actualMessageSendRangesOfAll: compiledMethods
		ifAbsent: absentBlock
		withPossibleMessageSends: shouldAddPossibleMessageSends
		using: self! !

!MethodNode methodsFor: '*LiveTyping' stamp: 'HAW 31/Dec/2019, 7:46:26 pm (UTC)'!
actualMessageSendsSelectorPositionsOfAll: compiledMethods ifAbsent: aBlock withPossibleMessageSends: shouldAddPossibleMessageSends

	^encoder
		actualMessageSendsSelectorPositionsOfAll: compiledMethods
		ifAbsent: aBlock
		withPossibleMessageSends: shouldAddPossibleMessageSends
		using: self
! !

!MethodNode methodsFor: '*LiveTyping' stamp: 'HAW 4/Dec/2018, 5:20:06 pm (UTC)'!
identifierPrintString

	^self selectorNode identifierPrintString .
	! !

!MethodNode methodsFor: '*LiveTyping' stamp: 'HAW 19/Dec/2018, 9:31:08 pm (UTC)'!
nodeTypePrintString

	^'method'! !

!MethodNode methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 6:50:17 pm (UTC)'!
topBlockTempsMap

	self blockExtentsToTempsMap associationsDo: [ :anAssociation | anAssociation key first = 0 ifTrue: [ ^anAssociation value ]].

	self error: 'Should not happen, there is always a topContext'! !

!MethodNode methodsFor: '*LiveTyping' stamp: 'HAW 19/Dec/2018, 4:35:04 pm (UTC)'!
topParseNodeIncluding: aPosition ifAbsent: anAbsentBlock

	^encoder topParseNodeIncluding: aPosition ifAbsent: anAbsentBlock
! !

!MethodNode methodsFor: '*LiveTyping' stamp: 'HAW 4/Dec/2018, 5:15:37 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	"I assume that if somebody wants the types of a method it is looking for the return types - Hernan"
	^aCompiledMethod returnTypes ! !

!MethodNode methodsFor: '*LiveTyping' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
variableNodeNamed: aVariableName

	^self completeSourceRanges keys detect: [ :aNode | aNode name = aVariableName ]! !

!MethodNode methodsFor: '*LiveTyping' stamp: 'HAW 4/May/2020, 7:14:44 pm (UTC)'!
withTopParseNodeIncluding: aPosition do: aBlock ifAbsent: anAbsentBlock

	| nodeAndPosition |

	nodeAndPosition :=self topParseNodeIncluding: aPosition ifAbsent: [ ^ anAbsentBlock value ].

	^aBlock value: nodeAndPosition key
	! !

!LeafNode methodsFor: '*LiveTyping' stamp: 'HAW 10/Aug/2019, 8:24:10 pm (UTC)'!
isSameAs: aParseNode

	^(super isSameAs: aParseNode)
		or: [ (aParseNode isKindOf: self class) and: [ key = aParseNode key ]]! !

!LeafNode methodsFor: '*LiveTyping' stamp: 'HAW 11/Jul/2019, 8:16:31 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	^#()! !

!LiteralNode methodsFor: '*LiveTyping' stamp: 'HAW 17/Dec/2018, 7:42:45 pm (UTC)'!
nodeTypePrintString

	^'literal'! !

!LiteralNode methodsFor: '*LiveTyping' stamp: 'HAW 3/Dec/2018, 2:40:40 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	^Array with: self literalValue class! !

!SelectorNode methodsFor: '*LiveTyping' stamp: 'HAW 19/Dec/2018, 9:34:16 pm (UTC)'!
identifierPrintString

	^key printString ! !

!VariableNode methodsFor: '*LiveTyping' stamp: 'HAW 16/Jan/2019, 11:05:06 pm (UTC)'!
nodeTypePrintString

	^'pseudo var'! !

!VariableNode methodsFor: '*LiveTyping' stamp: 'HAW 6/Nov/2020, 7:25:13 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	"This is other possible implementation... the problem is that self can be referenced in a method that
	is being executed in a subclass, so self in that context is the subclass no the class where the method
	is defined.
	If I use the below implementation, the Float>>#storeOn:base: version RNG 10/12/2018 05:43:39
	passes the typecheck. If the above implementation is used, that version does not passes the type check
	because 'self infinite' returns type will be True and not Boolean.
	On the other hand, with the below implementation, if in ProtoObject I type 'self initialize ' and ask for the
	autocompleter, it will look for selectors in all subclasses of ProtoObject, while with the above implementation
	it does not.
	In a statically typed language, self would 'statically' reference only to instances of the class where the method
	is defined, in dynamically typed languages self it would be valid to send a message to self defined in a subclass
	because self could be referencing an instance of a subclass. So the behavior of self when analized statically is
	different, although sending a message to self not defined in the method's class hierarchy is not really a good
	practice.
	This is something to continue thinking about. Maybe both strategies are valid and contextual to what we are
	doing, if typechecking or autocompete, etc - Hernan "

	self isSelfPseudoVariable ifTrue: [ ^{aCompiledMethod methodClass} ].
	"self isSelfPseudoVariable ifTrue: [ ^aCompiledMethod methodClass withAllSubclasses ]."

	self isSuperPseudoVariable ifTrue: [
		"If there is a message send to super in ProtoObject, the type is ProtoObject - Hernan"
		^{aCompiledMethod methodClass superclass ifNil: [ aCompiledMethod methodClass ] ifNotNil: [ :aClass | aClass ]} ].
	"self isSuperPseudoVariable ifTrue: [ ^aCompiledMethod methodClass superclass withAllSubclasses ]."

	self isTruePseudoVariable ifTrue: [ ^`Array with: true class` ].
	self isFalsePseudoVariable ifTrue: [ ^`Array with: false class` ].
	self isThisContextPseudoVariable ifTrue: [ ^`Array with: MethodContext` ].
	self isNilPseudoVariable ifTrue: [ ^`Array with: nil class` ].

	self error: 'Unsupported variable node'! !

!InstanceVariableNode methodsFor: '*LiveTyping' stamp: 'HAW 16/Jan/2019, 11:03:18 pm (UTC)'!
nodeTypePrintString

	^'inst var'! !

!InstanceVariableNode methodsFor: '*LiveTyping' stamp: 'HAW 3/Dec/2018, 2:40:40 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	^ aCompiledMethod typesOfInstanceVariableNamed: name ifAbsent: [ #() ]! !

!LiteralVariableNode methodsFor: '*LiveTyping' stamp: 'HAW 16/Jan/2019, 11:03:23 pm (UTC)'!
nodeTypePrintString

	^'literal var'! !

!LiteralVariableNode methodsFor: '*LiveTyping' stamp: 'HAW 3/Dec/2018, 2:40:40 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	^ Array with: key value class! !

!TempVariableNode methodsFor: '*LiveTyping' stamp: 'HAW 14/Dec/2018, 9:38:26 am (UTC)'!
nodeTypePrintString

	^self isArg
		ifTrue: [ 'parameter' ]
		ifFalse: [ 'temporary' ]! !

!TempVariableNode methodsFor: '*LiveTyping' stamp: 'HAW 3/Dec/2018, 2:40:40 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	^aCompiledMethod typesOfVariableNamed: name ifAbsent: [ #() ]! !

!UndeclaredVariableNode methodsFor: '*LiveTyping' stamp: 'HAW 18/Dec/2018, 11:25:42 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: aSet

	^#()! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 19/Dec/2018, 9:36:48 pm (UTC)'!
identifierPrintString

	^selector identifierPrintString ! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 9/Aug/2019, 10:46:40 pm (UTC)'!
isAnd

	^self selectorSymbol = #and:! !

!MessageNode methodsFor: '*LiveTyping-comparing' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
isAnyEqualityComparison

	^#(#== #= #~= #~~) includes: self selectorSymbol! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:14:38 pm (UTC)'!
isAnyKindOfIf

	| selectorSymbol |

	selectorSymbol := self selectorSymbol.

	^ selectorSymbol = #ifTrue:ifFalse:
		or: [ selectorSymbol = #ifTrue:
		or: [ selectorSymbol = #ifFalse:
		or: [ selectorSymbol = #ifFalse:ifTrue ]]]
		! !

!MessageNode methodsFor: '*LiveTyping-comparing' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
isClassComparedToObjectClass

	^self isFirstArgumentClassMessageSend and: [ self isReceiverLiteralBehavior ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:30:58 pm (UTC)'!
isClassEqualOrIdenticalToObjectClass

	^self isEqualOrIdentical and: [ self isReceiverLiteralBehavior and: [ self isFirstArgumentClassMessageSend ]]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:27:35 pm (UTC)'!
isClassMessageSend

	^self selectorSymbol = #class! !

!MessageNode methodsFor: '*LiveTyping-comparing' stamp: 'HAW 29/Dec/2026, 10:08:08 pm (UTC)'!
isClassNameComparedToObjectClassName

	^self isFirstArgumentClassNameMessageSend and: [ self isReceiverNameOfLiteralBehavior ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:43:43 pm (UTC)'!
isClassNotEqualOrNotIdenticalToObjectClass

	^self isNotEqualOrNotIdentical and: [ self isReceiverLiteralBehavior and: [ self isFirstArgumentClassMessageSend ]]! !

!MessageNode methodsFor: '*LiveTyping-comparing' stamp: 'HAW 29/Dec/2026, 9:54:29 pm (UTC)'!
isClassSymbolComparedToObjectClassName

	^self isFirstArgumentClassNameMessageSend and: [ self isReceiverAClassNameSymbol ]! !

!MessageNode methodsFor: '*LiveTyping-comparing' stamp: 'HAW 29/Dec/2026, 9:53:50 pm (UTC)'!
isComparingEqualityForClassNameWithObjectClassName

	^self isAnyEqualityComparison
		and: [ self isObjectClassNameComparedToClassName or: [ self isClassNameComparedToObjectClassName ] ]! !

!MessageNode methodsFor: '*LiveTyping-comparing' stamp: 'HAW 29/Dec/2026, 9:54:29 pm (UTC)'!
isComparingEqualityForClassSymbolWithObjectClassName

	^self isAnyEqualityComparison
		and: [ self isObjectClassNameComparedToClassSymbol or: [ self isClassSymbolComparedToObjectClassName ] ]! !

!MessageNode methodsFor: '*LiveTyping-comparing' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
isComparingEqualityForClassWithObjectClass

	^self isAnyEqualityComparison
		and: [ self isObjectClassComparedToClass or: [ self isClassComparedToObjectClass ] ]! !

!MessageNode methodsFor: '*LiveTyping-comparing' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
isComparingEqualityForLiteralWithObject

	^self isAnyEqualityComparison
		and: [ self isObjectComparedToLiteral or: [ self isLiteralComparedToObject ] ]! !

!MessageNode methodsFor: '*LiveTyping-comparing' stamp: 'HAW 30/Dec/2026, 2:17:37 pm (UTC)'!
isComparingEqualityToNil

	^self isAnyEqualityComparison and: [ self isFirstArgumentNil or: [ self isReceiverNil ] ]! !

!MessageNode methodsFor: '*LiveTyping-comparing' stamp: 'HAW 30/Dec/2026, 2:18:49 pm (UTC)'!
isComparingToNil

	^self isComparingEqualityToNil or: [ self isNotNil ]! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 30/Dec/2026, 3:59:46 pm (UTC)'!
isConjunction

	^self isAnd or: [ self isManyAnd ]! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 30/Dec/2026, 3:59:46 pm (UTC)'!
isDisjunction

	^self isOr or: [ self isManyOr ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:21:22 pm (UTC)'!
isEqualOrIdentical

	^self selectorSymbol = #== or: [ self selectorSymbol = #= ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:20:48 pm (UTC)'!
isEqualOrIdenticalToNil

	^self isEqualOrIdentical and: [ self isFirstArgumentNil ]! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 29/Dec/2026, 9:54:29 pm (UTC)'!
isFirstArgumentAClassNameSymbol

	^self isFirstArgumentSymbol and: [ (Smalltalk classNamed: arguments first key) notNil ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:33:56 pm (UTC)'!
isFirstArgumentClassMessageSend

	^ arguments first isMessageNode and: [ arguments first isClassMessageSend ]! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 29/Dec/2026, 9:53:50 pm (UTC)'!
isFirstArgumentClassNameMessageSend

	^self isFirstArgumentNameMessageSend
		and: [ arguments first receiver isMessageNode ]
		and: [ arguments first receiver isClassMessageSend ]! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
isFirstArgumentLiteral

	^arguments first isLiteralNode! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:30:24 pm (UTC)'!
isFirstArgumentLiteralBehavior

	^arguments first isLiteralVariableNode and: [ arguments first isReferencingBehavior ]! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 29/Dec/2026, 9:53:50 pm (UTC)'!
isFirstArgumentNameMessageSend

	^arguments first isMessageNode and: [ arguments first isNameMessageSend ]! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 29/Dec/2026, 10:08:08 pm (UTC)'!
isFirstArgumentNameOfLiteralBehavior

	^self isFirstArgumentNameMessageSend and: [ arguments first isReceiverLiteralBehavior ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:21:46 pm (UTC)'!
isFirstArgumentNil

	^ arguments first isNilPseudoVariable ! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 29/Dec/2026, 9:54:29 pm (UTC)'!
isFirstArgumentSymbol

	^arguments first isLiteralNode and: [ arguments first key isSymbol ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:11:43 pm (UTC)'!
isIfNil

	^self selectorSymbol = #ifNil:! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 10/Aug/2019, 4:36:16 pm (UTC)'!
isIfNotNil

	^self selectorSymbol = #ifNotNil:! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 22/Aug/2019, 7:44:03 pm (UTC)'!
isIfWithMessageNodeAsCondition

	^self isAnyKindOfIf and: [ self receiverOrCascadeReceiver isMessageNode ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 3/Aug/2019, 1:17:06 pm (UTC)'!
isIsKindOfWithLiteralBehavior

	^self selectorSymbol = #isKindOf: and: [ self isFirstArgumentLiteralBehavior ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:16:09 pm (UTC)'!
isIsNil

	^self selectorSymbol = #isNil! !

!MessageNode methodsFor: '*LiveTyping-comparing' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
isLiteralComparedToObject

	"Comparing a literal with another literal says nothing about types."

	^self isReceiverLiteral and: [ self isFirstArgumentLiteral not ]! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 30/Dec/2026, 6:12:34 pm (UTC)'!
isLogicalOperator

	^self isConjunction or: [ self isDisjunction ]! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 30/Dec/2026, 3:59:46 pm (UTC)'!
isManyAnd

	^#(#and:and: #and:and:and: #and:and:and:and:) includes: self selectorSymbol! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 30/Dec/2026, 3:59:46 pm (UTC)'!
isManyOr

	^#(#or:or: #or:or:or: #or:or:or:or:) includes: self selectorSymbol! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 29/Dec/2026, 9:53:50 pm (UTC)'!
isNameMessageSend

	^self selectorSymbol = #name! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 29/Dec/2026, 9:51:34 pm (UTC)'!
isNegated

	^self selectorSymbol = #not! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:23:21 pm (UTC)'!
isNilEqualOrIdenticalTo

	^self isEqualOrIdentical and: [ self isReceiverNil ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:39:30 pm (UTC)'!
isNilNotEqualOrNotIdenticalTo

	^self isNotEqualOrNotIdentical and: [ self isReceiverNil ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:37:53 pm (UTC)'!
isNotEqualOrNotIdentical

	^self selectorSymbol = #~~ or: [ self selectorSymbol = #~= ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:37:10 pm (UTC)'!
isNotEqualOrNotIdenticalToNil

	^self isNotEqualOrNotIdentical and: [ self isFirstArgumentNil ]
	! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:18:20 pm (UTC)'!
isNotNil

	^self selectorSymbol = #notNil! !

!MessageNode methodsFor: '*LiveTyping-comparing' stamp: 'HAW 29/Dec/2026, 9:48:45 pm (UTC)'!
isObjectClassComparedToClass

	^self isReceiverClassMessageSend and: [ self isFirstArgumentLiteralBehavior ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:30:24 pm (UTC)'!
isObjectClassEqualOrIdenticalToClass

	^self isEqualOrIdentical and: [ self isReceiverClassMessageSend and: [ self isFirstArgumentLiteralBehavior ]]

	! !

!MessageNode methodsFor: '*LiveTyping-comparing' stamp: 'HAW 29/Dec/2026, 10:08:08 pm (UTC)'!
isObjectClassNameComparedToClassName

	^self isReceiverClassNameMessageSend and: [ self isFirstArgumentNameOfLiteralBehavior ]! !

!MessageNode methodsFor: '*LiveTyping-comparing' stamp: 'HAW 29/Dec/2026, 9:54:29 pm (UTC)'!
isObjectClassNameComparedToClassSymbol

	^self isReceiverClassNameMessageSend and: [ self isFirstArgumentAClassNameSymbol ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:42:04 pm (UTC)'!
isObjectClassNotEqualOrNotIdenticalToClass

	^self isNotEqualOrNotIdentical and: [ self isReceiverClassMessageSend and: [ self isFirstArgumentLiteralBehavior ]]

	! !

!MessageNode methodsFor: '*LiveTyping-comparing' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
isObjectComparedToLiteral

	^self isFirstArgumentLiteral! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 22/Aug/2019, 2:19:20 am (UTC)'!
isOr

	^self selectorSymbol = #or:! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 29/Dec/2026, 9:54:29 pm (UTC)'!
isReceiverAClassNameSymbol

	^self isReceiverSymbol and: [ (Smalltalk classNamed: receiver key) notNil ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:27:15 pm (UTC)'!
isReceiverClassMessageSend

	^receiver isMessageNode and: [ receiver isClassMessageSend ]
! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 29/Dec/2026, 9:53:50 pm (UTC)'!
isReceiverClassNameMessageSend

	^self isReceiverNameMessageSend
		and: [ receiver receiver isMessageNode ]
		and: [ receiver receiver isClassMessageSend ]! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 30/Dec/2026, 12:29:21 pm (UTC)'!
isReceiverLiteral

	^receiver isLiteralNode! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:31:23 pm (UTC)'!
isReceiverLiteralBehavior

	^receiver isLiteralVariableNode and: [ receiver isReferencingBehavior ]! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 29/Dec/2026, 9:53:50 pm (UTC)'!
isReceiverNameMessageSend

	^receiver isMessageNode and: [ receiver isNameMessageSend ]! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 29/Dec/2026, 10:08:08 pm (UTC)'!
isReceiverNameOfLiteralBehavior

	^self isReceiverNameMessageSend and: [ receiver isReceiverLiteralBehavior ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 2/Aug/2019, 10:23:38 pm (UTC)'!
isReceiverNil

	^receiver isNilPseudoVariable
! !

!MessageNode methodsFor: '*LiveTyping-checking' stamp: 'HAW 29/Dec/2026, 9:54:29 pm (UTC)'!
isReceiverSymbol

	^receiver isLiteralNode and: [ receiver key isSymbol ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 6:16:08 pm (UTC)'!
liveTypeIn: aCompiledMethod addingIncompleteTypeInfoTo: aCollectionOfReasons within: aContextApplier

	| receiverLiveType |

	receiverLiveType := self receiverOrCascadeReceiver
		liveTypeIn: aCompiledMethod
		addingIncompleteTypeInfoTo: aCollectionOfReasons
		within: aContextApplier.

	^LiveType for: (self
		returnTypesWhenSentToAll: receiverLiveType classes
		addingIncompleteTypeInfoTo: aCollectionOfReasons)! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 5:09:23 pm (UTC)'!
logicalOperands

	"The compiler rewrites the arguments of and: and or:, so the arguments as they were written are asked for."

	^{ receiver }, (self originalArguments collect: [ :anArgument | anArgument asLogicalOperand ])! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 6:12:34 pm (UTC)'!
logicalOperandsBefore: anArgument

	^self logicalOperands first: (self originalArguments indexOf: anArgument)! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 14/Dec/2018, 9:40:34 am (UTC)'!
nodeTypePrintString

	^'message'! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 21/Aug/2019, 5:19:01 pm (UTC)'!
receiverTypesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	^self receiverTypesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons castingWith: NoTypeCastApplier new! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 22/Aug/2019, 1:29:41 am (UTC)'!
receiverTypesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons castingWith: aTypeCastApplier

	^self receiverOrCascadeReceiver typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons castingWith: aTypeCastApplier ! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 6:14:58 pm (UTC)'!
returnTypesWhenSentToAll: aCollectionOfReceiverTypes addingIncompleteTypeInfoTo: aCollectionOfReasons

	| sentSelector |

	sentSelector := self selectorSymbol.

	^aCollectionOfReceiverTypes
		inject: Set new
		into: [ :messageReturnTypes :aReceiverType |
			(aReceiverType lookupSelector: sentSelector)
				ifNil: [
					aCollectionOfReasons add: (IncompleteTypeInfoError dueToMissingImplementationOf:
						(MethodReference class: aReceiverType selector: sentSelector)) ]
				ifNotNil: [ :implementor | | returnTypes |
					returnTypes := implementor returnTypes.
					returnTypes isEmpty
						ifTrue: [
							aCollectionOfReasons add:
								(IncompleteTypeInfoWarning dueToNoReturnTypeOf: implementor methodReference) ]
						ifFalse: [
							messageReturnTypes addAll:
								(returnTypes collect: [ :aType | aType asTypeFor: aReceiverType ]) ] ].
			messageReturnTypes ]! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 6:46:47 pm (UTC)'!
typeContextAfterEvaluatingIn: aContextApplier

	^aContextApplier contextAfterMessage: self! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 21/Aug/2019, 5:19:01 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	^self typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons castingWith: NoTypeCastApplier new! !

!MessageNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 6:14:58 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons castingWith: aTypeCastApplier

	| receiverTypes |

	receiverTypes := aTypeCastApplier
		receiverTypesFor: self
		in: aCompiledMethod
		addingIncompleteTypeInfoTo: incompleteTypeInfoReasons.

	^self returnTypesWhenSentToAll: receiverTypes addingIncompleteTypeInfoTo: incompleteTypeInfoReasons! !

!ReturnNode methodsFor: '*LiveTyping' stamp: 'HAW 27/Nov/2018, 8:56:18 am (UTC)'!
identifierPrintString

	^'^'! !

!ReturnNode methodsFor: '*LiveTyping' stamp: 'HAW 19/Dec/2018, 7:33:50 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	^aCompiledMethod returnTypes
! !

!TemporariesDeclarationNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Apr/2020, 7:51:22 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	^#()! !

!TemporaryDeclarationNode methodsFor: '*LiveTyping' stamp: 'HAW 30/Apr/2020, 7:48:36 pm (UTC)'!
typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons

	^variableNode typesIn: aCompiledMethod addingIncompleteTypeInfoTo: incompleteTypeInfoReasons
! !

!Behavior methodsFor: '*LiveTyping' stamp: 'HAW 12/Sep/2026, 11:04:43 pm (UTC)'!
allSelectorsBelowObject

	^self withAllSuperclasses
		inject: IdentitySet new
		into: [ :selectors :aClass |
			(aClass inheritsFrom: Object) ifTrue: [ selectors addAll: aClass selectors ].
			selectors ]! !

!Behavior methodsFor: '*LiveTyping' stamp: 'HAW 12/Sep/2026, 10:57:17 pm (UTC)'!
commonSuperclassWith: aClass

	^self withAllSuperclasses detect: [ :aSuperclass | aClass includesBehavior: aSuperclass ]! !

!Behavior methodsFor: '*LiveTyping' stamp: 'HAW 5/Oct/2018, 12:07:29 am (UTC)'!
indexOfInstanceVariable: anInstVarName ifAbsent: aBlock

	^self allInstVarNames indexOf: anInstVarName ifAbsent: aBlock ! !

!Behavior methodsFor: '*LiveTyping' stamp: 'HAW 4/Oct/2018, 6:49:12 pm (UTC)'!
initializeMethodsTypeInformation

	self methodsDo: [ :aCompiledMethod | aCompiledMethod initializeTypeInformation ]! !

!Behavior methodsFor: '*LiveTyping' stamp: 'HAW 20/Oct/2018, 9:36:25 pm (UTC)'!
methodVariablesTypesOf: aMethod

	^MethodVariablesTypes of: aMethod ! !

!Behavior methodsFor: '*LiveTyping' stamp: 'HAW 18/Jul/2019, 7:35:15 pm (UTC)'!
typeCheck

	^(ManyMethodsTypeChecker forClass: self) value! !

!Behavior methodsFor: '*LiveTyping' stamp: 'HAW 21/Aug/2019, 3:54:47 pm (UTC)'!
withAllSubclassesImplementing: aSelector addTo: implementors

	self withAllSubclassesDo: [ :aBehavior |
		(aBehavior includesSelector: aSelector) ifTrue: [ implementors add: (MethodReference class: aBehavior selector: aSelector) ]].

	^implementors! !

!Behavior class methodsFor: '*LiveTyping' stamp: 'HAW 28/Jun/2020, 2:31:14 pm (UTC)'!
createHierarchyInstanceVariableTypeInfoOf: anInstVarName with: types

	(self isSuperclassInstVarName: anInstVarName) ifTrue: [^self createSuperclassTypeInfo].

	^super createHierarchyInstanceVariableTypeInfoOf: anInstVarName with: types

	! !

!Behavior class methodsFor: '*LiveTyping' stamp: 'HAW 28/Jun/2020, 2:31:14 pm (UTC)'!
createLocalInstanceVariableTypeInfoOf: anInstVarName with: types

	(self isSuperclassInstVarName: anInstVarName) ifTrue: [^self createSuperclassTypeInfo].

	^super createLocalInstanceVariableTypeInfoOf: anInstVarName with: types

	! !

!Behavior class methodsFor: '*LiveTyping' stamp: 'HAW 6/Mar/2019, 9:39:01 pm (UTC)'!
createMethodReturnRawTypesOf: aMethod

	((aMethod selector = #new or: [ aMethod selector = #new: ])
		and: [ aMethod methodClass = Behavior ]) ifTrue: [ ^nil ].

	^super createMethodReturnRawTypesOf: aMethod

	! !

!Behavior class methodsFor: '*LiveTyping' stamp: 'HAW 19/Jul/2019, 8:54:47 pm (UTC)'!
createMethodReturnTypeInfoOf: aMethod

	(aMethod methodClass = Behavior and: [ #(new new: basicNew basicNew:) includes: aMethod selector ])
		ifTrue: [ ^ ReturnTypeInfo of: aMethod are: `{ InstanceType new }` ].

	^super createMethodReturnTypeInfoOf: aMethod

	! !

!Behavior class methodsFor: '*LiveTyping' stamp: 'HAW 28/Jun/2020, 2:31:01 pm (UTC)'!
createSuperclassTypeInfo

	^ LocalInstanceVariableTypeInfo
		of: self superclassInstVarName
		in: self
		are: `{Class. Metaclass. UndefinedObject }`! !

!Behavior class methodsFor: '*LiveTyping' stamp: 'HAW 28/Jun/2020, 2:31:14 pm (UTC)'!
isSuperclassInstVarName: anInstVarName

	^ anInstVarName = self superclassInstVarName! !

!Behavior class methodsFor: '*LiveTyping' stamp: 'HAW 28/Jun/2020, 2:30:50 pm (UTC)'!
superclassInstVarName

	^ 'superclass'! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 18/Dec/2026, 8:43:29 pm (UTC)'!
addReturnTypesAt: aSelector inheriting: anInheritedImplementation to: aCollectionOfTypes

	| implementation |

	implementation := self compiledMethodAt: aSelector ifAbsent: [ anInheritedImplementation ].
	implementation isAbstract ifFalse: [
		aCollectionOfTypes addAll: (implementation returnTypes collect: [ :aType | aType asTypeFor: self ]) ].

	self subclassesDo: [ :aSubclass |
		aSubclass addReturnTypesAt: aSelector inheriting: implementation to: aCollectionOfTypes ]! !

!ClassDescription methodsFor: '*LiveTyping-unload-private' stamp: 'HAW 23/Feb/2019, 2:09:13 am (UTC)'!
allRawTypesUnload: aClassToUnload

	self
		instanceVariablesRawTypesUnload: aClassToUnload;
		methodsAllRawTypesUnload: aClassToUnload
! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 18/Dec/2026, 8:43:29 pm (UTC)'!
allSubclassesImplementationsReturnTypesOf: aCompiledMethod

	| types |

	types := Set new.
	self subclassesDo: [ :aSubclass |
		aSubclass addReturnTypesAt: aCompiledMethod selector inheriting: aCompiledMethod to: types ].

	^types asArray! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 18/Dec/2026, 8:16:13 pm (UTC)'!
asLiveType

	^ClassLiveType of: self! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 16/Jan/2019, 1:58:40 am (UTC)'!
asTypeFor: aReceiverType

	^self! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 1:34:28 am (UTC)'!
commonSelectorsOfInstanceVariableNamed: anInstVarName

	^(self instanceVariablesTypes typeInfoOf: anInstVarName) commonSelectors
	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 1:37:08 am (UTC)'!
commonSelectorsOfInstanceVariableNamed: anInstVarName previousTo: aSuperclassToExclude

	^(self instanceVariablesTypes typeInfoOf: anInstVarName) commonSelectorsPreviousTo: aSuperclassToExclude
	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 1:38:50 am (UTC)'!
commonSelectorsOfInstanceVariableNamedPreviousToObject: anInstVarName

	^(self instanceVariablesTypes typeInfoOf: anInstVarName) commonSelectorsPreviousToObject! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 2:13:07 am (UTC)'!
commonSelectorsOfMethodVariableNamed: aVarName at: aSelector

	^(self typeInfoOfMethodVariableNamed: aVarName at: aSelector) commonSelectors
	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 2:13:47 am (UTC)'!
commonSelectorsOfMethodVariableNamed: aVarName at: aSelector previousTo: aSuperclassToExclude

	^(self typeInfoOfMethodVariableNamed: aVarName at: aSelector) commonSelectorsPreviousTo: aSuperclassToExclude
	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 2:14:26 am (UTC)'!
commonSelectorsOfMethodVariableNamedPreviousToObject: aVarName at: aSelector

	^(self typeInfoOfMethodVariableNamed: aVarName at: aSelector) commonSelectorsPreviousToObject! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 20/Oct/2018, 11:50:14 pm (UTC)'!
commonSupertypeOfInstanceVariableNamed: anInstVarName

	^(self instanceVariablesTypes typeInfoOf: anInstVarName) commonSupertype
	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 1:39:42 am (UTC)'!
commonSupertypeOfInstanceVariableNamed: anInstVarName ifNoTypes: aBlock

	^(self instanceVariablesTypes typeInfoOf: anInstVarName) commonSupertypeIfNoTypes: aBlock
	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 2:15:25 am (UTC)'!
commonSupertypeOfMethodVariableNamed: aVarName at: aSelector

	^(self typeInfoOfMethodVariableNamed: aVarName at: aSelector) commonSupertype
	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 2:15:50 am (UTC)'!
commonSupertypeOfMethodVariableNamed: aVarName at: aSelector ifNoTypes: aBlock

	^(self typeInfoOfMethodVariableNamed: aVarName at: aSelector) commonSupertypeIfNoTypes: aBlock
	! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 17/Jan/2019, 4:00:35 pm (UTC)'!
createHierarchyInstanceVariableTypeInfoOf: anInstVarName with: types

	^HierarchyInstanceVariableTypeInfo of: anInstVarName in: self are: types! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 21/Nov/2018, 10:53:13 pm (UTC)'!
createInstanceVariableRawTypesFor: anInstVarName

	^self createRawTypesOfSize: (self instanceVariableRawTypesSizeFor: anInstVarName).

	! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 16/Oct/2018, 11:41:00 am (UTC)'!
createInstanceVariablesRawTypes

	^ Array new: self instSize.
	! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 17/Jan/2019, 3:50:46 pm (UTC)'!
createLocalInstanceVariableTypeInfoOf: anInstVarName with: types

	^LocalInstanceVariableTypeInfo of: anInstVarName in: self are: types! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 6/Mar/2019, 9:28:57 pm (UTC)'!
createMethodReturnRawTypesOf: aMethod

	aMethod isQuickReturnSelf ifTrue: [ ^nil ].
	aMethod isReturnSpecial ifTrue: [ ^nil ].

	^self createRawTypesOfSize: (self methodReturnRawTypesSizeOf: aMethod) ! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 21/Aug/2019, 3:24:01 am (UTC)'!
createMethodReturnTypeInfoOf: aCompiledMethod

	aCompiledMethod isReturnField ifTrue: [
		^ReturnTypeInfo of: aCompiledMethod are: (aCompiledMethod methodClass typesOfInstanceVariableAt: aCompiledMethod returnField + 1) asArray ].
	aCompiledMethod isQuickReturnSelf ifTrue: [
		^ReturnTypeInfo of: aCompiledMethod are: `{ SelfType new }` ].
	aCompiledMethod isReturnSpecial ifTrue: [
		^ReturnTypeInfo
			of: aCompiledMethod
			are:  (`{{true class}. {false class}. {nil class}. {-1 class}. {0 class}. {1 class}. {2 class}}` at: aCompiledMethod primitive - 256) ].
	aCompiledMethod isAbstract ifTrue: [
		^ReturnTypeInfo of: aCompiledMethod are: (self allSubclassesImplementationsReturnTypesOf: aCompiledMethod) ].

	^ ReturnTypeInfo of: aCompiledMethod ! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 21/Nov/2018, 10:53:13 pm (UTC)'!
createMethodVariableRawTypesFor: varName in: method

	^ self createRawTypesOfSize: (self methodVariableRawTypesSizeFor: varName in: method)
! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 28/Feb/2019, 7:43:19 pm (UTC)'!
createMethodVariableTypeInfoOf: aVarName in: method are: types

	^ MethodVariableTypeInfo of: aVarName in: method are: types ! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 21/Nov/2018, 10:53:13 pm (UTC)'!
createRawTypesOfSize: aSize

	^aSize = 0 ifTrue: [ nil ] ifFalse: [ Array new: aSize ]
! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 20/Oct/2018, 9:19:19 pm (UTC)'!
defaultRawTypesSize

	^10! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 30/May/2023, 2:39:59 am (UTC)'!
disableLiveTyping

	Smalltalk isLiveTypingInstalled ifTrue: [ instanceVariablesRawTypes := nil ]! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 24/Apr/2023, 3:40:38 pm (UTC)'!
disableLiveTypingForAll

	"Disables collecting types for inst var and methods - Hernan"

	self disableLiveTyping.
	self methodsDo: [ :aCompiledMethod | aCompiledMethod disableLiveTyping ].! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 3/Apr/2024, 6:39:12 pm (UTC)'!
doNotCheckForUnload

	self class
		compileSilently: #unloadFromAllRawTypes
		classified: ClassOrganizer defaultMethodCategory ! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 16/Oct/2018, 11:43:30 am (UTC)'!
initializeEachInstanceVariableRawTypes

	self instanceVariablesTypes initializeEachInstanceVariableRawTypes	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'Install-BaseImageTests 2/May/2020, 8:02:21 pm (UTC)'!
initializeInstanceVariablesRawTypes

	"
	self initializeInstanceVariablesTypes
	"
	self isObsolete ifFalse: [
		instanceVariablesRawTypes := self createInstanceVariablesRawTypes.
		self initializeEachInstanceVariableRawTypes ]! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 16/Oct/2018, 4:06:09 am (UTC)'!
initializeInstanceVariablesRawTypesWithAllInstances

	"
	self initializeInstanceVariablesTypes
	"

	self
		initializeInstanceVariablesRawTypes;
		storeAllInstancesCurrentTypes! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 6/Mar/2019, 9:36:58 pm (UTC)'!
initializeTypeInformation

	self
		initializeInstanceVariablesRawTypes;
		initializeMethodsTypeInformation ! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 10/Aug/2019, 2:22:52 pm (UTC)'!
initializeTypeInformationWithAllInstances

	self
		initializeTypeInformation;
		storeAllInstancesCurrentTypes! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 20/Oct/2018, 9:20:19 pm (UTC)'!
instanceVariableRawTypesSizeFor: anInstVarName

	^self defaultRawTypesSize ! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 16/Oct/2018, 4:04:22 am (UTC)'!
instanceVariablesRawTypes

	^ instanceVariablesRawTypes ! !

!ClassDescription methodsFor: '*LiveTyping-unload-private' stamp: 'HAW 23/Feb/2019, 2:01:56 am (UTC)'!
instanceVariablesRawTypesUnload: aClassToUnload

	InstanceVariablesTypes unload: aClassToUnload fromAllRawTypesOf: instanceVariablesRawTypes
	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 4/Oct/2018, 11:06:00 pm (UTC)'!
instanceVariablesTypes

	^InstanceVariablesTypes of: self! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 13/Sep/2026, 10:29:20 pm (UTC)'!
liveTypeOfInstanceVariableNamed: anInstanceVariableName

	^(self typeInfoOfInstanceVariableNamed: anInstanceVariableName) liveType! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 13/Sep/2026, 10:30:05 pm (UTC)'!
liveTypeOfInstanceVariableNamed: anInstanceVariableName ifAbsent: anAbsentBlock

	^(self typeInfoOfInstanceVariableNamed: anInstanceVariableName ifAbsent: [ ^anAbsentBlock value ]) liveType! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 13/Sep/2026, 10:36:23 pm (UTC)'!
liveTypeOfMethodVariableNamed: aVariableName at: aSelector

	^(self typeInfoOfMethodVariableNamed: aVariableName at: aSelector) liveType! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 27/Feb/2019, 10:53:33 pm (UTC)'!
methodReturnRawTypesSizeOf: aMethod

	^ aMethod isReturnField
		ifTrue: [ 0 ]
		ifFalse: [ self defaultRawTypesSize ]! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 20/Oct/2018, 9:20:05 pm (UTC)'!
methodVariableRawTypesSizeFor: varName in: method

	^self defaultRawTypesSize

! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 2:04:39 am (UTC)'!
methodVariablesTypesAt: aSelector

	^(self compiledMethodAt: aSelector) methodVariablesTypes ! !

!ClassDescription methodsFor: '*LiveTyping-unload-private' stamp: 'HAW 23/Feb/2019, 2:10:03 am (UTC)'!
methodsAllRawTypesUnload: aClassToUnload

	self methodsDo: [ :aCompiledMethod | aCompiledMethod allRawTypesUnload: aClassToUnload ]! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 23/Oct/2018, 3:25:45 pm (UTC)'!
printInstanceVariablesTypesOn: aStream

	^ self instanceVariablesTypes printVariablesTypesOn: aStream
	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 2:02:03 am (UTC)'!
returnCommonSelectorsAt: aSelector

	^(self returnTypeInfoAt: aSelector) commonSelectors

	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 2:02:03 am (UTC)'!
returnCommonSelectorsAt: aSelector previousTo: aSuperclassToExclude

	^(self returnTypeInfoAt: aSelector) commonSelectorsPreviousTo: aSuperclassToExclude

	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 2:02:03 am (UTC)'!
returnCommonSelectorsPreviousToObjectAt: aSelector

	^(self returnTypeInfoAt: aSelector) commonSelectorsPreviousToObject

	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 2:02:03 am (UTC)'!
returnCommonSupertypeAt: aSelector

	^(self returnTypeInfoAt: aSelector) commonSupertype

	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 2:02:03 am (UTC)'!
returnCommonSupertypeAt: aSelector ifNoTypes: aBlock

	^(self returnTypeInfoAt: aSelector) commonSupertypeIfNoTypes: aBlock
	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 13/Sep/2026, 11:50:01 pm (UTC)'!
returnLiveTypeAt: aSelector

	^(self compiledMethodAt: aSelector) returnLiveType! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 2:02:03 am (UTC)'!
returnTypeInfoAt: aSelector

	^(self compiledMethodAt: aSelector) returnTypeInfo ! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 10/Aug/2019, 3:55:26 pm (UTC)'!
returnTypeInfoAt: aSelector ifAbsent: anAbsentBlock

	^self
		compiledMethodAt: aSelector
		ifPresent: [:aCompiledMethod | aCompiledMethod returnTypeInfo ]
		ifAbsent: anAbsentBlock ! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 10/Aug/2019, 4:00:50 pm (UTC)'!
returnTypeInfoAt: aSelector ifPresent: aPresentBlock ifAbsent: anAbsentBlock

	^self
		compiledMethodAt: aSelector
		ifPresent: [:aCompiledMethod | aPresentBlock value: aCompiledMethod returnTypeInfo ]
		ifAbsent: anAbsentBlock ! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 2:02:14 am (UTC)'!
returnTypesAt: aSelector

	^(self returnTypeInfoAt: aSelector) types

	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 10/Aug/2019, 4:01:21 pm (UTC)'!
returnTypesAt: aSelector ifAbsent: anAbsentBlock

	^self
		returnTypeInfoAt: aSelector
		ifPresent: [ :aReturnTypeInfo | aReturnTypeInfo types ]
		ifAbsent: anAbsentBlock! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 24/Apr/2023, 3:31:38 pm (UTC)'!
shouldLiveTypingBeDisabled

	^#('Morphic' 'Graphics') anySatisfy: [ :aCategoryPrefix | self category beginsWith: aCategoryPrefix ]! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 5/Oct/2018, 6:13:39 pm (UTC)'!
storeAllInstancesCurrentTypes

	self instanceVariablesTypes storeAllInstancesCurrentTypes! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 20/Oct/2018, 11:48:30 pm (UTC)'!
typeInfoOfInstanceVariableNamed: anInstVarName

	^self instanceVariablesTypes typeInfoOf: anInstVarName ! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 23/Oct/2018, 6:57:58 pm (UTC)'!
typeInfoOfInstanceVariableNamed: anInstVarName ifAbsent: aBlock

	^self instanceVariablesTypes typeInfoOf: anInstVarName ifAbsent: aBlock! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 2:08:50 am (UTC)'!
typeInfoOfMethodVariableNamed: aVarName at: aSelector

	^(self methodVariablesTypesAt: aSelector) typeInfoOf: aVarName! !

!ClassDescription methodsFor: '*LiveTyping-private' stamp: 'HAW 17/Dec/2018, 10:03:20 pm (UTC)'!
typedDefinition

	^String streamContents: [ :stream |
		stream nextPutAll: self definition.
		self printInstanceVariablesTypesOn: stream]! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 30/Oct/2018, 1:10:39 am (UTC)'!
typesOfInstanceVariableAt: anIndex

	^self typesOfInstanceVariableNamed: (self allInstVarNames at: anIndex)! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 20/Oct/2018, 11:49:14 pm (UTC)'!
typesOfInstanceVariableNamed: anInstVarName

	^(self instanceVariablesTypes typeInfoOf: anInstVarName) types
	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 24/Oct/2018, 11:11:50 pm (UTC)'!
typesOfInstanceVariableNamed: anInstVarName ifAbsent: aBlock

	^(self instanceVariablesTypes typeInfoOf: anInstVarName ifAbsent: [ ^aBlock value ]) types
	! !

!ClassDescription methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 2:12:14 am (UTC)'!
typesOfMethodVariableNamed: aVarName at: aSelector

	^(self typeInfoOfMethodVariableNamed: aVarName at: aSelector) types
	! !

!Class methodsFor: '*LiveTyping' stamp: 'HAW 23/Feb/2019, 1:58:55 am (UTC)'!
unloadFromAllRawTypes

	ProtoObject withAllSubclassesDo: [ :aClass | self unloadFromAllRawTypesOf: aClass ]
! !

!Class methodsFor: '*LiveTyping' stamp: 'HAW 23/Feb/2019, 1:58:55 am (UTC)'!
unloadFromAllRawTypesOf: aClass

	aClass allRawTypesUnload: self! !

!Class class methodsFor: '*LiveTyping' stamp: 'HAW 28/Jun/2020, 2:31:50 pm (UTC)'!
createSuperclassTypeInfo

	^ LocalInstanceVariableTypeInfo
		of: self superclassInstVarName
		in: self
		are: `{Class. UndefinedObject }`

	! !

!Metaclass class methodsFor: '*LiveTyping' stamp: 'HAW 28/Jun/2020, 2:32:09 pm (UTC)'!
createSuperclassTypeInfo

	^ LocalInstanceVariableTypeInfo
		of: self superclassInstVarName
		in: self
		are: `{Class. Metaclass. }`! !

!Collection methodsFor: '*LiveTyping' stamp: 'HAW 12/Sep/2026, 11:11:48 pm (UTC)'!
commonSuperclass

	| aClass |

	aClass := self anyOne.

	^(self copyWithout: aClass)
		inject: aClass
		into: [ :commonSuperclass :anotherClass | commonSuperclass commonSuperclassWith: anotherClass ]! !

!Collection methodsFor: '*LiveTyping' stamp: 'HAW 22/Dec/2026, 1:14:56 pm (UTC)'!
implementorsLookedUpFor: aSelector

	^self
		select: [ :aClass | aClass canUnderstand: aSelector ]
		thenCollect: [ :aClass | aClass lookupSelector: aSelector ]! !

!Collection methodsFor: '*LiveTyping' stamp: 'HAW 12/Sep/2026, 11:06:58 pm (UTC)'!
includesNil

	^self includes: UndefinedObject! !

!Collection methodsFor: '*LiveTyping' stamp: 'HAW 14/Mar/2019, 2:47:11 pm (UTC)'!
inject: aCollector addingAll: aBlock

	self do: [ :anObject | aCollector addAll: (aBlock value: anObject) ].

	^aCollector ! !

!Collection methodsFor: '*LiveTyping' stamp: 'HAW 14/Mar/2019, 9:17:55 pm (UTC)'!
reject: aRejectBlock thenCollect: aCollectBlock

	^(self reject: aRejectBlock) collect: aCollectBlock ! !

!SequenceableCollection methodsFor: '*LiveTyping' stamp: 'HAW 30/Sep/2026, 4:39:16 pm (UTC)'!
withoutDuplicates

	^self
		inject: OrderedCollection new
		into: [ :distinctElements :anElement |
			(distinctElements includes: anElement) ifFalse: [ distinctElements add: anElement ].
			distinctElements ]! !

!ArrayedCollection class methodsFor: '*LiveTyping' stamp: 'HAW 6/Mar/2019, 9:43:24 pm (UTC)'!
createMethodReturnRawTypesOf: aCompiledMethod

	aCompiledMethod selector == #size ifTrue: [ ^nil ].

	^super createMethodReturnRawTypesOf: aCompiledMethod ! !

!ArrayedCollection class methodsFor: '*LiveTyping' stamp: 'HAW 13/Mar/2019, 12:22:09 am (UTC)'!
createMethodReturnTypeInfoOf: aCompiledMethod

	aCompiledMethod selector == #size ifTrue: [ ^ ReturnTypeInfo of: aCompiledMethod are: `{ Integer }`].

	^super createMethodReturnTypeInfoOf: aCompiledMethod ! !

!Array methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:25:39 pm (UTC)'!
addType: aType ifFull: aFullBlock

	self withIndexDo: [ :typeAtIndex :rawTypesIndex |
		typeAtIndex = aType ifTrue: [ ^self ].
		typeAtIndex ifNil: [ ^self at: rawTypesIndex put: aType ]].

	^aFullBlock value.! !

!Array methodsFor: '*LiveTyping' stamp: 'HAW 17/Jul/2019, 2:35:11 am (UTC)'!
annotateTypeOf: aValue at: anIndex

	| rawTypes |

	rawTypes := self at: anIndex ifAbsent: [^self].
	rawTypes addType: aValue class ifFull: []! !

!Array methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:56:09 pm (UTC)'!
doesStoreTypes

	^true! !

!Array methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:55:21 pm (UTC)'!
isMegamorphic

	^self last notNil
		! !

!Array methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:33:30 pm (UTC)'!
isTypesEmpty

	^self isEmpty or: [self first isNil ]! !

!Array methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:34:30 pm (UTC)'!
removeAllTypes

	self atAllPut: nil! !

!Array methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:36:29 pm (UTC)'!
removeType: aType ifAbsent: anAbsentBlock

	| typeIndex |

	typeIndex := self indexOf: aType ifAbsent: [ ^anAbsentBlock value ].

	self replaceFrom: typeIndex to: self size - 1 with: self startingAt: typeIndex + 1.
	self at: self size put: nil! !

!Array methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:50:57 pm (UTC)'!
types

	| firstEmptyIndex |

	firstEmptyIndex := self indexOf: nil ifAbsent: [^ self copy ].
	firstEmptyIndex = 1 ifTrue: [ ^#() ].

	^self copyFrom: 1 to: firstEmptyIndex-1 	! !

!Array methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:51:36 pm (UTC)'!
typesSize

	| firstIndexOfNil |

	firstIndexOfNil := self indexOf: nil ifAbsent: [ ^self size ].

	^firstIndexOfNil - 1! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 18/Aug/2019, 2:05:08 am (UTC)'!
actualSendersOf: aCompiledMethod

	^self actualSendersOf: aCompiledMethod using: self methodNode
	! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 18/Aug/2019, 2:04:42 am (UTC)'!
actualSendersOf: aCompiledMethod using: aCompiledMethodMethodNode

	| sendersCollector |

	sendersCollector := ActualMessageSendsCollector in: self of: aCompiledMethod.
	aCompiledMethodMethodNode accept: sendersCollector.

	^sendersCollector ! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 23/Feb/2019, 2:10:48 am (UTC)'!
allRawTypesUnload: aClassToUnload

	self withPropertiesDo: [ :properties | properties allRawTypesUnload: aClassToUnload ]
	! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 17/Jul/2019, 2:33:22 am (UTC)'!
annotateRemoteTemporaryTypeOf: aValue at: anIndex

	"See keepTemporaryTypeInfoAt:of: - Hernan"

	self
		withPropertiesDo: [ :properties | properties annotateRemoteTemporaryTypeOf: aValue at: anIndex ]
		ifSelector: [ :selector | ]! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 17/Jul/2019, 2:30:52 am (UTC)'!
annotateReturnTypeOf: aValue

	"See keepTemporaryTypeInfoAt:of: - Hernan"

	self
		withPropertiesDo: [ :properties | properties annotateReturnTypeOf: aValue ]
		ifSelector: [ :selector | ]! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 17/Jul/2019, 2:33:45 am (UTC)'!
annotateTemporaryTypeOf: aValue at: aTemporaryIndex

	"Used on code simulation.
	It bypasses MethodVariables and MethodVariableTypes for performance reason.
	If the method is not keeping type info or the index is invalid or the types array is full, it does nothing
	because we do not want to get error while debugging - Hernan"

	self
		withPropertiesDo: [ :properties | properties annotateTemporaryTypeOf: aValue at: aTemporaryIndex ]
		ifSelector: [ :selector | ]
		! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 8/Feb/2019, 9:32:23 pm (UTC)'!
caretAutoCompleterDocumentation

	^ Text string: String newLineString, '^ ' attributes: (SHTextStylerST80 attributesFor: #return)! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 18/Aug/2019, 2:29:11 pm (UTC)'!
compiledMethod

	"To be polimorphic with MethodReference - Hernan"
	^self! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 6/Mar/2019, 10:42:14 pm (UTC)'!
copyTypeInformationFrom: aMethodForSameSelectorAndClass using: aMethodNode

	| properties |

	self selector = aMethodForSameSelectorAndClass selector ifFalse: [ self error: 'Should not copy type information from a method with different selector' ].
	self methodClass name = aMethodForSameSelectorAndClass methodClass name ifFalse: [  self error: 'Should not copy type information of a method from different class' ].

	properties := self properties.
	"I have to set it because #properties creates a new AdditionaMethodState but does not set it - Hernan"
	self penultimateLiteral: properties.
	aMethodForSameSelectorAndClass
		withPropertiesDo: [ :otherMethodProperties | properties copyTypeInformationFrom: otherMethodProperties ]
		ifSelector: [ :selector | properties initializeTypeInformationUsing: aMethodNode ]! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 30/May/2023, 2:22:17 am (UTC)'!
disableLiveTyping

	Smalltalk isLiveTypingInstalled
		ifTrue: [
			self
				withPropertiesDo: [:additionalMethodState | additionalMethodState disableLiveTyping ]
				ifSelector: [ :aSelector | ]]! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 14/Mar/2019, 5:21:27 pm (UTC)'!
doesOnlySurelySend: aCompiledMethod

	| actualMessageSendsCollector |

	actualMessageSendsCollector := self actualSendersOf: aCompiledMethod.

	^actualMessageSendsCollector hasOnlySureMessageSends! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 6:25:51 pm (UTC)'!
initializeTypeInformation

	self initializeTypeInformationUsing: self methodNode! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 6:25:37 pm (UTC)'!
initializeTypeInformationUsing: aMethodNode

	| properties |

	properties := self properties.
	"I have to set it because #properties creates a new AdditionaMethodState but does not set it - Hernan"
	self penultimateLiteral: properties.
	properties initializeTypeInformationUsing: aMethodNode ! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 17/Jul/2019, 9:31:17 pm (UTC)'!
isAnnotatingTypes

	^self withPropertiesDo: [ :properties | true ] ifSelector: [ :selector | false ] ! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 9/Aug/2019, 10:11:12 pm (UTC)'!
isPrimitive

	^ self primitive ~= 0! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 30/Oct/2018, 12:35:23 am (UTC)'!
isQuickReturnSelf

	^self primitive = 256! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 20/Aug/2019, 6:57:40 pm (UTC)'!
isReturnSpecialFalse

	^self primitive = 258! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 3/Aug/2019, 1:50:08 pm (UTC)'!
isReturnSpecialTrue

	^self primitive = 257! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 6:48:26 pm (UTC)'!
liveTypeOf: aParseNode withNode: aMethodNode within: aContextNode addingIncompleteTypeInfoTo: aCollectionOfReasons

	^(ContextAppliersMethodVisitor
		for: self
		with: aMethodNode
		on: aParseNode
		within: aContextNode
		addingIncompleteTypeInfoTo: aCollectionOfReasons) liveType! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 13/Sep/2026, 10:30:46 pm (UTC)'!
liveTypeOfInstanceVariableNamed: anInstanceVariableName

	^self methodClass liveTypeOfInstanceVariableNamed: anInstanceVariableName! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 13/Sep/2026, 10:33:51 pm (UTC)'!
liveTypeOfVariableNamed: aVariableName

	^(self typeInfoOfVariableNamed: aVariableName) liveType! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 13/Sep/2026, 10:35:06 pm (UTC)'!
liveTypeOfVariableNamed: aVariableName ifAbsent: anAbsentBlock

	^(self methodVariablesTypes typeInfoOf: aVariableName ifAbsent: [ ^anAbsentBlock value ]) liveType! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 20/Dec/2026, 10:43:47 pm (UTC)'!
liveTypingAutoCompleterDocumentation

	^ self
		autoCompleterDocumentationAppendingToParameter: [ :aParameterName |
			self parameterTypeAutoCompleterDocumentationOf: aParameterName ]
		toReturn: [
			self caretAutoCompleterDocumentation append: self returnTypeAutoCompleterDocumentation ]! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 20/Oct/2018, 9:36:01 pm (UTC)'!
methodVariablesTypes

	^self methodClass methodVariablesTypesOf: self! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 20/Dec/2026, 10:43:47 pm (UTC)'!
parameterTypeAutoCompleterDocumentationOf: aParameterName

	^ Text
		string: (self liveTypeOfVariableNamed: aParameterName ifAbsent: [ EmptyLiveType new ]) reducedPrintString
		attributes: (SHTextStylerST80 attributesFor: #tempVar)! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 23/Oct/2018, 5:43:21 pm (UTC)'!
printTypeInfoOn: aStream

	| variablesTypes beforeVariablesTypesPosition |

	variablesTypes := self methodVariablesTypes.
	beforeVariablesTypesPosition := aStream position.

	variablesTypes printVariablesTypesOn: aStream.
	beforeVariablesTypesPosition = aStream position
		ifTrue: [ variablesTypes printTypesInfoHeaderOn: aStream ]
		ifFalse: [ aStream position: aStream position - 1].

	self returnTypeInfo printOn: aStream.
	aStream newLine.
	variablesTypes printTypesInfoFooterOn: aStream! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 18/Dec/2026, 7:23:33 pm (UTC)'!
returnLiveType

	^self returnTypeInfo liveType! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 6/Mar/2019, 9:57:21 pm (UTC)'!
returnRawTypes

	^self typeAnnotationsHolder returnRawTypes
	! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 20/Dec/2026, 10:43:22 pm (UTC)'!
returnTypeAutoCompleterDocumentation

	^ Text
		string: self returnLiveType reducedPrintString
		attributes: (SHTextStylerST80 attributesFor: #tempVar)! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 18/Jan/2019, 9:59:19 pm (UTC)'!
returnTypeInfo

	^ self methodClass createMethodReturnTypeInfoOf: self ! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 4:26:02 am (UTC)'!
returnTypes

	^self returnTypeInfo types! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 22/Dec/2026, 1:14:56 pm (UTC)'!
sureMessageSendsRangesOf: aSentSelector whenSendTo: aReceiverTypes

	^self sureMessageSendsRangesOfAll: (aReceiverTypes implementorsLookedUpFor: aSentSelector)! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 22/Dec/2026, 1:13:03 pm (UTC)'!
sureMessageSendsRangesOfAll: sentImplementors

	| methodNode ranges |

	methodNode := self methodNode.
	ranges := Set new.

	sentImplementors do: [ :anImplementor | | collector |
		collector := ActualMessageSendsCollector in: self of: anImplementor.
		methodNode accept: collector.
		collector sureMessageSends do: [ :aMessageSend |
			ranges add: (methodNode rangeForNode: aMessageSend ifAbsent: [ self error: 'Should not happen' ]) ] ].

	^ranges! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 27/Mar/2019, 2:03:42 pm (UTC)'!
typeAnnotationsHolder

	^self
		withPropertiesDo: [ :properties | properties ]
		ifSelector: [ :aSelector | MethodNotAnnotatingTypes signalFor: self ].

! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 18/Jul/2019, 8:44:11 pm (UTC)'!
typeCheck

	^(MethodTypeChecker for: self) value! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 6/Dec/2018, 9:08:13 pm (UTC)'!
typeInfoOfVariableNamed: aVarName

	^self methodVariablesTypes typeInfoOf: aVarName! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 6/Dec/2018, 9:08:31 pm (UTC)'!
typeInfoOfVariableNamed: aVarName ifAbsent: aBlock

	^self methodVariablesTypes typeInfoOf: aVarName ifAbsent: aBlock! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 30/Dec/2026, 6:48:26 pm (UTC)'!
typesOf: aParseNode withNode: aMethodNode within: aContextNode addingIncompleteTypeInfoTo: aCollectionOfReasons

	^(self
		liveTypeOf: aParseNode
		withNode: aMethodNode
		within: aContextNode
		addingIncompleteTypeInfoTo: aCollectionOfReasons) classes asArray! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 3:08:07 am (UTC)'!
typesOfInstanceVariableNamed: anInstVarName

	^self methodClass typesOfInstanceVariableNamed: anInstVarName ! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 24/Oct/2018, 11:12:03 pm (UTC)'!
typesOfInstanceVariableNamed: anInstVarName ifAbsent: aBlock

	^self methodClass typesOfInstanceVariableNamed: anInstVarName ifAbsent: aBlock! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 21/Oct/2018, 3:26:27 am (UTC)'!
typesOfVariableNamed: aVarName

	^self methodVariablesTypes typesOf: aVarName! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 23/Oct/2018, 7:03:59 pm (UTC)'!
typesOfVariableNamed: aVarName ifAbsent: aBlock

	^self methodVariablesTypes typesOf: aVarName ifAbsent: aBlock! !

!CompiledMethod methodsFor: '*LiveTyping' stamp: 'HAW 6/Mar/2019, 11:18:17 pm (UTC)'!
variablesRawTypes

	^self typeAnnotationsHolder variablesRawTypes! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 21/Aug/2019, 3:54:21 pm (UTC)'!
actualImplementorsOf: aSelector in: aClass

	| highestImplementorClass implementors |

	implementors := OrderedCollection new.
	highestImplementorClass := aClass
		highestClassImplementing: aSelector
		ifNone: [
			implementors add: (NotImplementedMethod class: aClass selector: aSelector).
			aClass ].

	^ highestImplementorClass withAllSubclassesImplementing: aSelector addTo: implementors.
	! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 4/Apr/2019, 12:39:05 pm (UTC)'!
allActualImplementorsOf: aSelector forAll: types

	^(AllActualImplementors of: aSelector forAll: types) value! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 21/Dec/2026, 11:29:00 pm (UTC)'!
allActualImplementorsOf: aSelector sentTo: aLiveType

	^(AllActualImplementors of: aSelector sentTo: aLiveType) value! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 4/Apr/2019, 12:56:28 pm (UTC)'!
allActualLocalImplementorsOf: sentSelector forAll: types

	^(AllActualLocalImplementors of: sentSelector forAll: types) value


! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 21/Dec/2026, 11:29:00 pm (UTC)'!
allActualLocalImplementorsOf: aSelector sentTo: aLiveType

	^(AllActualLocalImplementors of: aSelector sentTo: aLiveType) value! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 18/Mar/2019, 4:28:14 pm (UTC)'!
allActualSendersOn: aSentCompiledMethod

	| allSenders sureSenders possibleSenders actualMessageSendersCollector |

	allSenders := self allCallsOn: aSentCompiledMethod selector.

	sureSenders := OrderedCollection new.
	possibleSenders := OrderedCollection new.

	allSenders do: [ :aSender |
		actualMessageSendersCollector := aSender actualSendersOf: aSentCompiledMethod.
		actualMessageSendersCollector hasSureMessageSends ifTrue: [ sureSenders add: aSender ].
		actualMessageSendersCollector hasPossibleMessageSends ifTrue: [
			possibleSenders add: (PossibleSender in: aSender withPossibleMessageSends: actualMessageSendersCollector possibleMessageSends) ]].

	^Array with: sureSenders with: possibleSenders ! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 27/Mar/2019, 5:57:55 pm (UTC)'!
allActualSendersOn: sentSelector forAll: types whenSomeAreNotImplemented: someNotImplementedBlock whenNoImplementors: noImplementorsBlock

	| collector |

	collector := MultiImplementorsActualMessageSendsCollector
		on: sentSelector
		forAll: types
		whenSomeAreNotImplemented: someNotImplementedBlock
		whenNoImplementors: noImplementorsBlock.

	collector value.

	^collector
	! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 21/Dec/2026, 11:29:00 pm (UTC)'!
browseActualImplementorsFinder: anActualImplementorsFinder

	| label |

	label := anActualImplementorsFinder label.

	(anActualImplementorsFinder implementorsIsEmpty or: [ anActualImplementorsFinder notImplementedIsEmpty ])
		ifTrue: [
			self
				browseMessageList: anActualImplementorsFinder implementorsSorted
				name: label ]
		ifFalse: [
			MethodSetWindow
				openMessageList: anActualImplementorsFinder implementorsSorted, anActualImplementorsFinder notImplementedSorted
				label: '[', anActualImplementorsFinder implementorsSize printString, '/', anActualImplementorsFinder totalSize printString, '] ', label
				types: anActualImplementorsFinder types
				selector: nil ]

! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 22/Dec/2026, 12:16:00 am (UTC)'!
browseActualSendersCollector: aSendersCollector

	| notImplementedClassNames |

	notImplementedClassNames := aSendersCollector notImplementedClassNames.

	(notImplementedClassNames isEmpty or: [
		self shouldContinueWhen: aSendersCollector sentSelector isNotImplementedIn: notImplementedClassNames ])
			ifTrue: [ self openActualSendersCollectedBy: aSendersCollector value ]! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 19/Feb/2019, 5:04:31 pm (UTC)'!
browseAllActualImplementorsOf: aSelector for: aClass

	self browseAllActualImplementorsOf: aSelector forAll: (Array with: aClass)
! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 4/Apr/2019, 1:03:24 pm (UTC)'!
browseAllActualImplementorsOf: aSelector forAll: types

	| allActualImplementors |

	allActualImplementors := self allActualImplementorsOf: aSelector forAll: types.
	self browseActualImplementorsFinder: allActualImplementors ! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 21/Dec/2026, 11:35:01 pm (UTC)'!
browseAllActualImplementorsOf: aSelector sentTo: aLiveType

	self browseActualImplementorsFinder: (self allActualImplementorsOf: aSelector sentTo: aLiveType)! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 4/Apr/2019, 1:04:17 pm (UTC)'!
browseAllActualLocalImplementorsOf: sentSelector forAll: types

	| allActualLocalImplementors |

	allActualLocalImplementors := self allActualLocalImplementorsOf: sentSelector forAll: types.
	self browseActualImplementorsFinder: allActualLocalImplementors ! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 22/Dec/2026, 12:16:00 am (UTC)'!
browseAllActualSendersOn: aSentCompiledMethod

	self browseActualSendersCollector: (MultiImplementorsActualMessageSendsCollector for: { aSentCompiledMethod })! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 22/Dec/2026, 12:16:00 am (UTC)'!
browseAllActualSendersOn: aSentSelector forAll: aReceiverTypes
	"
	Smalltalk browseAllActualSendersOn: #digitLength forAll: (Array with: LargePositiveInteger with: SmallInteger)
	"

	| collector |

	collector := self
		allActualSendersOn: aSentSelector
		forAll: aReceiverTypes
		whenSomeAreNotImplemented: [ :notImplemented |
			(self shouldContinueWhen: aSentSelector isNotImplementedIn: notImplemented) ifFalse: [ ^self ]]
		whenNoImplementors: [  ^self inform: 'There are no implementors of ', aSentSelector , ' to look actual senders of' ].

	self openActualSendersCollectedBy: collector! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 19/Feb/2019, 5:03:55 pm (UTC)'!
browseAllActualmplementorsOf: aMethod

	self browseAllActualImplementorsOf: aMethod selector for: aMethod methodClass
! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 22/Dec/2026, 1:14:20 pm (UTC)'!
openActualSendersCollectedBy: aSendersCollector

	aSendersCollector messageListSize = 0 ifTrue: [
		^PopUpMenu inform: ('There are no actual senders of ', aSendersCollector sentSelector, ' implemented at\', aSendersCollector sentImplementorsClasses asCommaStringAnd) withNewLines ].

	MethodSetWindow
		openMessageList: aSendersCollector messageList
		label: aSendersCollector label
		sentImplementors: aSendersCollector sentImplementors
		selector: aSendersCollector sentSelector! !

!SystemDictionary methodsFor: '*LiveTyping' stamp: 'HAW 22/Dec/2026, 1:10:12 pm (UTC)'!
shouldContinueWhen: aSentSelector isNotImplementedIn: notImplementedClassNames

	| description |

	description := MultiImplementorsActualMessageSendsCollector
		descriptionOf: aSentSelector
		notImplementedIn: notImplementedClassNames.

	^self confirm: description, ' Continue?'! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 10:31:04 pm (UTC)'!
add: variableRawTypes to: anArrayOfRawTypes mapping: variableName to: variableTypeIndex in: variableNameToIndex

	"I abuse of the #at:ifAbsentPut: of OrderedCollection because I know that indexes do not repeat
	and doing so I do not have to calculate the size first - Hernan"
	anArrayOfRawTypes at: variableTypeIndex ifAbsentPut: [ variableRawTypes ].

	^variableNameToIndex at: variableName put: variableTypeIndex ! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 23/Feb/2019, 2:11:56 am (UTC)'!
allRawTypesUnload: aClassToUnload

	self
		variablesRawTypesUnload: aClassToUnload;
		returnRawTypesUnload: aClassToUnload ! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 17/Jul/2019, 2:35:11 am (UTC)'!
annotateRemoteTemporaryTypeOf: aValue at: anIndex

	remoteVectorRawTypes annotateTypeOf: aValue at: anIndex ! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 17/Jul/2019, 2:30:52 am (UTC)'!
annotateReturnTypeOf: aValue

	returnRawTypes addType: aValue class ifFull: []! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 17/Jul/2019, 2:35:11 am (UTC)'!
annotateTemporaryTypeOf: aValue at: aTemporaryIndex

	variablesRawTypes annotateTypeOf: aValue at: aTemporaryIndex ! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 6/Mar/2019, 10:39:17 pm (UTC)'!
copyTypeInformationFrom: anotherAdditionalMethodState

	variablesRawTypes := anotherAdditionalMethodState variablesRawTypes.
	returnRawTypes := anotherAdditionalMethodState returnRawTypes.
	remoteVectorRawTypes := anotherAdditionalMethodState remoteVectorRawTypes.
	variableNameToTypeIndex := anotherAdditionalMethodState variableNameToTypeIndex.
	variableNameToRemoteVectorTypeIndex := anotherAdditionalMethodState variableNameToRemoteVectorTypeIndex.
	! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 24/Apr/2023, 3:49:35 pm (UTC)'!
disableLiveTyping

	self
		initializeVariablesRawTypesWhenMethodHasNoVariables;
		disableLiveTypingForReturnTypes ! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 24/Apr/2023, 3:48:23 pm (UTC)'!
disableLiveTypingForReturnTypes

	returnRawTypes := nil ! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 10:39:28 pm (UTC)'!
doesPointToLocalSlot: variableIndexOrRemoteVectorInfo

	^variableIndexOrRemoteVectorInfo isInteger ! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 10:39:51 pm (UTC)'!
doesPointToRemoteVector: variableIndexOrRemoteVectorInfo

	^variableIndexOrRemoteVectorInfo isArray ! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 7:40:55 pm (UTC)'!
doesTheMethodHasVariables

	^method notNil and: [ method numTemps > 0 ]! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 10:39:51 pm (UTC)'!
initializeRawTypesOfVariableNamed: variableName at: variableIndexOrRemoteVectorInfo into: variablesTypes or: remoteVectorTypes with: argumentNames

	 | variableRawTypes |

	variableRawTypes := method methodClass createMethodVariableRawTypesFor: variableName in: method.
	(self doesPointToLocalSlot: variableIndexOrRemoteVectorInfo) ifTrue: [
		^self initializeWith: variableRawTypes variableNamed: variableName at: variableIndexOrRemoteVectorInfo into: variablesTypes with: argumentNames ].
	(self doesPointToRemoteVector: variableIndexOrRemoteVectorInfo) ifTrue: [
		^self initializeWith: variableRawTypes variableNamed: variableName atRemoteVectorIndex: variableIndexOrRemoteVectorInfo into: remoteVectorTypes ].

	self error: 'variableIndexOrRemoteVectorInfo type not supported'! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 28/Nov/2018, 5:34:14 pm (UTC)'!
initializeReturnRawTypes

	returnRawTypes := method
		ifNil: [ nil ]
		ifNotNil: [ method methodClass createMethodReturnRawTypesOf: method ]! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 10:41:49 pm (UTC)'!
initializeTypeInformationUsing: aMethodNode

	self initializeVariablesRawTypesUsing: aMethodNode.
	self initializeReturnRawTypes
! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 7:42:05 pm (UTC)'!
initializeVariablesRawTypesUsing: aMethodNode

	self doesTheMethodHasVariables
		ifTrue: [ self initializeVariablesRawTypesWhenMethodHasVariablesUsing: aMethodNode ]
		ifFalse: [ self initializeVariablesRawTypesWhenMethodHasNoVariables ]

! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 10:23:56 pm (UTC)'!
initializeVariablesRawTypesWhenMethodHasNoVariables

	"I use nil instead of emtpy array/dictionary to save memory space and VM speed. It is a tradeoff
	I do not like but necessary as implementation detail - Hernan"

	variablesRawTypes := nil.
	remoteVectorRawTypes := nil.
	variableNameToTypeIndex := nil.
	variableNameToRemoteVectorTypeIndex := nil
! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 10:25:24 pm (UTC)'!
initializeVariablesRawTypesWhenMethodHasVariablesUsing: aMethodNode

	| argumentNames remoteVectorTypes variablesTypes |

	argumentNames := aMethodNode argumentNames.
	variablesTypes := OrderedCollection new.
	remoteVectorTypes := OrderedCollection new.

	variableNameToTypeIndex := Dictionary new.
	variableNameToRemoteVectorTypeIndex := Dictionary new.

	aMethodNode topBlockTempsMap do: [ :aTempMap |
		self
			initializeRawTypesOfVariableNamed: aTempMap first
			at: aTempMap second
			into: variablesTypes
			or: remoteVectorTypes
			with: argumentNames ].

	"There is no need to add a slot for the remote vector because the VM
	takes cares of arrays of types arrays size - Hernan"

	"If there are no variable rawTypes and var name to index are initialized with nil
	to save memory space and speedup the VM - Hernan"
	variablesTypes isEmpty
		ifTrue: [ variablesRawTypes := variableNameToTypeIndex := nil ]
		ifFalse: [ variablesRawTypes := variablesTypes asArray ].

	remoteVectorTypes isEmpty
		ifTrue: [ remoteVectorRawTypes := variableNameToRemoteVectorTypeIndex := nil ]
		ifFalse: [ remoteVectorRawTypes := remoteVectorTypes asArray ]
! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 10:33:49 pm (UTC)'!
initializeWith: variableRawTypes variableNamed: variableName at: variableIndex into: variablesTypes with: argumentNames

	| variableTypeIndex |

	"Arguments are in reversed order in the stack, to make the VM faster I reverse the position in the types array
	to aligned it with the stack - Hernan"
	variableTypeIndex := (argumentNames includes: variableName)
		ifTrue: [ argumentNames size - variableIndex + 1 ]
		ifFalse: [ variableIndex ].

	self add: variableRawTypes to: variablesTypes mapping: variableName to: variableTypeIndex in: variableNameToTypeIndex! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 10:29:45 pm (UTC)'!
initializeWith: variableRawTypes variableNamed: variableName atRemoteVectorIndex: removeVectorVariableInfo into: remoteVectorTypes

	| variableTypeIndex |

	"The first element of the array is the position of the remove vector in the context, the second
	is the index of the variable in the remove vector - Hernan"
	variableTypeIndex := removeVectorVariableInfo second.

	self add: variableRawTypes to: remoteVectorTypes mapping: variableName to: variableTypeIndex in: variableNameToRemoteVectorTypeIndex
	! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 28/Feb/2019, 8:03:27 pm (UTC)'!
numberOfVariables

	^(self sizeOf: variablesRawTypes) + (self sizeOf: remoteVectorRawTypes)! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 10:21:54 pm (UTC)'!
rawTypesOf: aVariableName ifAbsent: anAbsentBlock

	^ self
		rawTypesOf: aVariableName
		mappingToIndexWith: variableNameToTypeIndex
		into: variablesRawTypes
		ifAbsent: [
			self
				rawTypesOf: aVariableName
				mappingToIndexWith: variableNameToRemoteVectorTypeIndex
				into: remoteVectorRawTypes
				ifAbsent: anAbsentBlock ]
! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 10:20:13 pm (UTC)'!
rawTypesOf: aVariableName mappingToIndexWith: variableNameToIndexMapping into: anArrayOfRawTypes ifAbsent: anAbsentBlock

	| variableIndex |

	variableNameToIndexMapping ifNil: [ ^anAbsentBlock value ].
	variableIndex := variableNameToIndexMapping at: aVariableName ifAbsent: [ ^anAbsentBlock value ].

	^anArrayOfRawTypes at: variableIndex! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 9:09:38 pm (UTC)'!
remoteVectorRawTypes

	^remoteVectorRawTypes ! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 28/Nov/2018, 5:35:23 pm (UTC)'!
returnRawTypes

	^returnRawTypes ! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 23/Feb/2019, 2:11:56 am (UTC)'!
returnRawTypesUnload: aClassToUnload

	ReturnTypeInfo unload: aClassToUnload from: returnRawTypes ! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 28/Feb/2019, 8:04:00 pm (UTC)'!
sizeOf: anArrayOfRawTypesOrNil

 	^ anArrayOfRawTypesOrNil ifNil: [ 0 ] ifNotNil: [ anArrayOfRawTypesOrNil size ]
! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 28/Oct/2018, 11:31:31 pm (UTC)'!
storeOn: aStream

	"review this!!"! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 7/Mar/2019, 8:21:21 pm (UTC)'!
variableNameToIndex: aVariableNameToTypeIndex do: aBlock

	aVariableNameToTypeIndex ifNotNil: [ aVariableNameToTypeIndex keysDo: aBlock ]! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 10:14:39 pm (UTC)'!
variableNameToRemoteVectorTypeIndex

	^variableNameToRemoteVectorTypeIndex! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 27/Feb/2019, 10:12:32 pm (UTC)'!
variableNameToTypeIndex

	^variableNameToTypeIndex! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 28/Feb/2019, 8:06:53 pm (UTC)'!
variablesNames

	| names |

	names := OrderedCollection new.
	self variablesNamesDo: [ :aVarName | names add: aVarName ].

	^names! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 28/Feb/2019, 8:06:22 pm (UTC)'!
variablesNamesDo: aBlock

	self variableNameToIndex: variableNameToTypeIndex do: aBlock.
	self variableNameToIndex: variableNameToRemoteVectorTypeIndex do: aBlock.
	! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 28/Nov/2018, 5:35:36 pm (UTC)'!
variablesRawTypes

	^variablesRawTypes ! !

!AdditionalMethodState methodsFor: '*LiveTyping' stamp: 'HAW 28/Feb/2019, 9:16:19 pm (UTC)'!
variablesRawTypesUnload: aClassToUnload

	MethodVariablesTypes
		unload: aClassToUnload fromAllRawTypesOf: variablesRawTypes;
		unload: aClassToUnload fromAllRawTypesOf: remoteVectorRawTypes
		! !

!MethodContext methodsFor: '*LiveTyping' stamp: 'HAW 20/Mar/2025, 9:55:17 pm (UTC)'!
popIntoTemporaryVariable: offset

	| index value |

	index := offset + 1.
	value := self pop.

	self at: index put: value.
	method annotateTemporaryTypeOf: value at: index
	! !

!MethodContext methodsFor: '*LiveTyping' stamp: 'Install-LiveTyping 25/Nov/2025, 10:18:33 pm (UTC)'!
return: value from: aSender
	"For simulation.  Roll back self to aSender and return value from it.  Execute any unwind blocks on the way.  ASSUMES aSender is a sender of self"

	| newTop |

	newTop := aSender sender.
	(aSender isDead or: [newTop isNil or: [newTop isDead]]) ifTrue:
		["I do not have to keep the type because it does not return - Hernan"
		^self pc: nil; send: #cannotReturn: to: self with: {value}].
	(self findNextUnwindContextUpTo: newTop) ifNotNil: 
		[:unwindProtectCtxt|
		"If #aboutToReturn:through: fails, I do not keep the type - Hernan"
		newTop := self send: #aboutToReturn:through: to: self with: {value. unwindProtectCtxt}.
		method annotateReturnTypeOf: value.
		^ newTop].
	
	self releaseTo: newTop.
	method annotateReturnTypeOf: value.
	newTop ifNotNil: [newTop push: value].
	
	^newTop
! !

!MethodContext methodsFor: '*LiveTyping' stamp: 'HAW 17/Jul/2019, 2:33:22 am (UTC)'!
storeIntoRemoteTemp: remoteTempIndex inVectorAt: tempVectorIndex

	| index value |

	index := remoteTempIndex + 1.
	value := self top.

	self object: (self at: tempVectorIndex + 1) basicAt: index put: value.
	method annotateRemoteTemporaryTypeOf: value at: index ! !

!Workspace methodsFor: '*LiveTyping' stamp: 'HAW 29/Oct/2018, 12:24:07 am (UTC)'!
selectedClassOrMetaClass

	^UndefinedObject ! !

!CodeProvider methodsFor: '*LiveTyping' stamp: 'HAW 2/Nov/2024, 10:33:51 pm (UTC)'!
browseActualSendersOf: aCompiledMethod

	Smalltalk browseAllActualSendersOn: aCompiledMethod ! !

!CodeProvider methodsFor: '*LiveTyping' stamp: 'HAW 2/Nov/2024, 10:33:29 pm (UTC)'!
confirmActualRemovalOf: aCompiledMethod

	^ (self hasNoActualSendersOrIsItself: aCompiledMethod)
		ifTrue: [self confirmRemovalWhenNoSenders ]
		ifFalse: [self confirmRemovalWhenHasSenders ].
! !

!CodeProvider methodsFor: '*LiveTyping' stamp: 'HAW 2/Nov/2024, 10:33:12 pm (UTC)'!
confirmRemovalWhenHasSenders

	| menu |

	menu := PopUpMenu
		labels: 'Remove it
Remove, then browse senders
Don''t remove, but show me those senders
Forget it -- do nothing -- sorry I asked'
		icons: #(acceptIcon acceptIcon cancelIcon cancelIcon).

	^menu startUpWithCaption: 'This message has real or posible sender(s)' ! !

!CodeProvider methodsFor: '*LiveTyping' stamp: 'HAW 2/Nov/2024, 10:32:29 pm (UTC)'!
confirmRemovalWhenNoSenders

	^ (self confirm: 'This message has no actual senders. Remove it anyway?') ifTrue: [1] ifFalse: [0]! !

!CodeProvider methodsFor: '*LiveTyping' stamp: 'HAW 2/Nov/2024, 10:32:07 pm (UTC)'!
hasNoActualSendersOrIsItself: aCompiledMethod

	| realSendersCount allSenders posibleSenders realSenders |

	allSenders := Smalltalk allActualSendersOn: aCompiledMethod.
	realSenders := allSenders first.
	posibleSenders := allSenders second.
	realSendersCount := realSenders size.

	^posibleSenders isEmpty
		and: [ realSendersCount = 0
			or: [ realSendersCount = 1
				and: [(realSenders first actualClass == aCompiledMethod methodClass and: [realSenders first methodSymbol == aCompiledMethod selector])]]]
! !

!CodeProvider methodsFor: '*LiveTyping' stamp: 'HAW 2/Nov/2024, 10:29:56 pm (UTC)'!
removeMessageCheckingActualSenders

	| confirmation |

	self currentCompiledMethod ifNotNil: [ :aCompiledMethod |
		confirmation := self confirmActualRemovalOf: aCompiledMethod.

		(confirmation = 1 or: [ confirmation = 2 ]) ifTrue: [self removeMethod: aCompiledMethod ].
		(confirmation = 2 or: [ confirmation = 3 ]) ifTrue: [self browseActualSendersOf: aCompiledMethod ]].

	! !

!CodeProvider methodsFor: '*LiveTyping' stamp: 'HAW 2/Nov/2024, 10:42:40 pm (UTC)'!
removeMethod: aMethod

	self subclassResponsibility ! !

!CodeProvider methodsFor: '*LiveTyping' stamp: 'HAW 10/Aug/2019, 9:47:52 pm (UTC)'!
resetMethodTypes

	self currentCompiledMethod initializeTypeInformation.
	! !

!CodeProvider methodsFor: '*LiveTyping' stamp: 'HAW 10/Aug/2019, 9:47:46 pm (UTC)'!
typeCheckMethod

	| typeChecker |

	typeChecker := self currentCompiledMethod typeCheck.
	typeChecker showResultsWith:  typeChecker method classAndSelector
	! !

!Browser methodsFor: '*LiveTyping' stamp: 'HAW 20/Dec/2026, 4:36:15 pm (UTC)'!
computeMessageEntriesIn: anAutocompleter ofBlockArgNamed: aName

	"This will change when type info for block arguments will be supported - Hernan"

	anAutocompleter computeMessageEntriesForLiveType: EmptyLiveType new! !

!Browser methodsFor: '*LiveTyping' stamp: 'HAW 20/Dec/2026, 4:36:15 pm (UTC)'!
computeMessageEntriesIn: anAutocompleter ofBlockTempVarNamed: aName

	"This will change when type info for block arguments will be supported - Hernan"

	anAutocompleter computeMessageEntriesForLiveType: EmptyLiveType new! !

!Browser methodsFor: '*LiveTyping' stamp: 'HAW 20/Dec/2026, 4:36:15 pm (UTC)'!
computeMessageEntriesIn: anAutocompleter ofInstVarNamed: aName

	| liveType |

	liveType := self selectedClassOrMetaClass
		ifNil: [ EmptyLiveType new ]
		ifNotNil: [ :selected | selected liveTypeOfInstanceVariableNamed: aName ifAbsent: [ EmptyLiveType new ] ].

	anAutocompleter computeMessageEntriesForLiveType: liveType! !

!Browser methodsFor: '*LiveTyping' stamp: 'HAW 20/Dec/2026, 4:36:15 pm (UTC)'!
computeMessageEntriesIn: anAutocompleter ofTempVarNamed: aName

	| liveType |

	liveType := currentCompiledMethod
		ifNil: [ EmptyLiveType new ]
		ifNotNil: [ currentCompiledMethod liveTypeOfVariableNamed: aName ifAbsent: [ EmptyLiveType new ] ].

	anAutocompleter computeMessageEntriesForLiveType: liveType! !

!Browser methodsFor: '*LiveTyping' stamp: 'HAW 2/Nov/2024, 10:42:30 pm (UTC)'!
removeMethod: aCompiledMethod

	aCompiledMethod methodClass removeSelector: aCompiledMethod selector.
	self
		messageListIndex: 0;
		changed: #messageList;
		setClassOrganizer.
	! !

!Browser methodsFor: '*LiveTyping' stamp: 'HAW 13/Aug/2022, 7:18:05 pm (UTC)'!
resetCategoryTypes

	| initializeWithInstances classes increment progressBar |

	selectedSystemCategory ifNotNil: [
		initializeWithInstances := self confirm: 'Do you want to initialize instance variables types with current instances?'.
		classes := systemOrganizer allClassesAt: selectedSystemCategory.
		classes size = 0 ifTrue: [ ^self ].
		progressBar := ProgressMorph label: 'Reseting types' subLabel: ''.
		progressBar openInWorld.
		increment := 1/classes size.
		[ classes do: [ :aClass |
			progressBar subLabel: aClass name.
			initializeWithInstances
				ifTrue: [ aClass initializeTypeInformationWithAllInstances ]
				ifFalse: [ aClass initializeTypeInformation ].
			progressBar incrDone: increment ].
		progressBar dismissMorph] fork ]
		! !

!Browser methodsFor: '*LiveTyping' stamp: 'HAW 10/Aug/2019, 9:52:24 pm (UTC)'!
resetClassType

	| initializeWithInstances |

	self selectedClass ifNotNil: [ :aSelectedClass |
		initializeWithInstances := self confirm: 'Do you want to initialize instance variables types with current instances?'.
		initializeWithInstances
			ifTrue: [ aSelectedClass initializeTypeInformationWithAllInstances ]
			ifFalse: [ aSelectedClass initializeTypeInformation ] ]! !

!Browser methodsFor: '*LiveTyping' stamp: 'HAW 13/Aug/2022, 7:20:46 pm (UTC)'!
typeCheckCategory

	| typeChecker |

	selectedSystemCategory ifNotNil: [
		typeChecker := ManyMethodsTypeChecker forAllClasses: (systemOrganizer allClassesAt: selectedSystemCategory).
		typeChecker value.
		typeChecker showResultsWith: selectedSystemCategory name ]

	! !

!Browser methodsFor: '*LiveTyping' stamp: 'HAW 10/Aug/2019, 9:51:08 pm (UTC)'!
typeCheckClass

	| typeChecker |

	typeChecker := self selectedClass ifNotNil: [ :aSelectedClass |
		typeChecker := aSelectedClass typeCheck.
		typeChecker showResultsWith: aSelectedClass name ]

	! !

!MethodSet methodsFor: '*LiveTyping' stamp: 'HAW 2/Nov/2024, 10:43:38 pm (UTC)'!
removeMethod: aCompiledMethod

	aCompiledMethod methodClass removeSelector: aCompiledMethod selector.
	self deleteFromMessageList: self selection.
	self reformulateList.
! !

!Boolean class methodsFor: '*LiveTyping' stamp: 'HAW 6/Mar/2019, 9:32:15 pm (UTC)'!
createMethodReturnRawTypesOf: aMethod

	(#(and: or: not eqv: xor: | &) includes: aMethod selector) ifTrue: [ ^nil ].

	^super createMethodReturnRawTypesOf: aMethod ! !

!Boolean class methodsFor: '*LiveTyping' stamp: 'HAW 18/Mar/2019, 5:52:09 pm (UTC)'!
createMethodReturnTypeInfoOf: aMethod

	(#(and: or: not eqv: xor: | &) includes: aMethod selector) ifTrue: [ ^ ReturnTypeInfo of: aMethod are:`{True. False.}` ].

	^super createMethodReturnTypeInfoOf: aMethod ! !

!Number class methodsFor: '*LiveTyping' stamp: 'HAW 6/Mar/2019, 9:24:59 pm (UTC)'!
createMethodReturnRawTypesOf: aMethod

	^(aMethod selector = #@ and: [ aMethod methodClass = Number ])
		ifTrue: [ nil ]
		ifFalse: [ super createMethodReturnRawTypesOf: aMethod ]! !

!Number class methodsFor: '*LiveTyping' stamp: 'HAW 16/Mar/2019, 3:08:37 pm (UTC)'!
createMethodReturnTypeInfoOf: aMethod

	^(aMethod selector = #@ and: [ aMethod methodClass = Number ])
		ifTrue: [ ReturnTypeInfo of: aMethod are: `{ Point }` ]
		ifFalse: [ super createMethodReturnTypeInfoOf: aMethod ]! !

!UndefinedObject methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:26:03 pm (UTC)'!
addType: aType ifFull: aFullBlock

	^aFullBlock value.! !

!UndefinedObject methodsFor: '*LiveTyping' stamp: 'HAW 17/Jul/2019, 2:35:11 am (UTC)'!
annotateTypeOf: aValue at: anIndex ! !

!UndefinedObject methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:56:15 pm (UTC)'!
doesStoreTypes

	^false! !

!UndefinedObject methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:54:03 pm (UTC)'!
includesNil

	^false! !

!UndefinedObject methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:55:29 pm (UTC)'!
isMegamorphic

	^false! !

!UndefinedObject methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:34:05 pm (UTC)'!
isTypesEmpty

	^true! !

!UndefinedObject methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:34:52 pm (UTC)'!
removeAllTypes

	! !

!UndefinedObject methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:36:45 pm (UTC)'!
removeType: aType ifAbsent: anAbsentBlock

	^anAbsentBlock value ! !

!UndefinedObject methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:51:07 pm (UTC)'!
types

	^#()! !

!UndefinedObject methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:51:45 pm (UTC)'!
typesSize

	^0 ! !

!Morph methodsFor: '*LiveTyping' stamp: 'HAW 17/Jul/2019, 8:22:14 pm (UTC)'!
doNotShowBalloonHelp

	self setProperty: #showBalloonHelp toValue: false! !

!Morph methodsFor: '*LiveTyping' stamp: 'HAW 17/Jul/2019, 8:23:53 pm (UTC)'!
shouldShowBalloonHelp

	^self valueOfProperty: #showBalloonHelp ifAbsent: [ true ]
	! !

!Morph methodsFor: '*LiveTyping' stamp: 'HAW 17/Jul/2019, 8:22:27 pm (UTC)'!
showBalloonHelp

	self setProperty: #showBalloonHelp toValue: true! !

!TextModelMorph methodsFor: '*LiveTyping' stamp: 'HAW 17/Jul/2019, 8:44:29 pm (UTC)'!
doNotShowBalloonHelp

	super doNotShowBalloonHelp.
	scroller doNotShowBalloonHelp! !

!CodeWindow methodsFor: '*LiveTyping' stamp: 'HAW 21/Feb/2019, 1:38:29 am (UTC)'!
browseActualImplementorsOfSelectedMethod

	self model currentCompiledMethod ifNotNil: [ :aSentCompileMethod |
		Smalltalk browseAllActualmplementorsOf: aSentCompileMethod ]! !

!CodeWindow methodsFor: '*LiveTyping' stamp: 'HAW 21/Feb/2019, 1:34:30 am (UTC)'!
browseActualSendersOfSelectedMethod

	self model currentCompiledMethod ifNotNil: [ :aSentCompileMethod |
		Smalltalk browseAllActualSendersOn: aSentCompileMethod ]! !

!MethodSetWindow class methodsFor: '*LiveTyping' stamp: 'HAW 22/Dec/2026, 1:14:20 pm (UTC)'!
openMessageList: messageList label: labelString sentImplementors: sentImplementors selector: aSentSelector

	| messageSet |

	messageSet := ActualSendersMessageSet messageList: messageList sentImplementors: sentImplementors.
	messageSet autoHighlightString: aSentSelector allOccurrences: false.

	^self open: messageSet label: labelString! !

!MethodSetWindow class methodsFor: '*LiveTyping' stamp: 'HAW 22/Dec/2026, 1:14:56 pm (UTC)'!
openMessageList: messageList label: labelString types: aReceiverTypes selector: aSentSelector

	^self
		openMessageList: messageList
		label: labelString
		sentImplementors: (aReceiverTypes implementorsLookedUpFor: aSentSelector)
		selector: aSentSelector! !

!ChangeSelectorSendersStepWindow methodsFor: '*LiveTyping' stamp: 'HAW 28/Mar/2019, 9:48:53 pm (UTC)'!
codePane

	^codePane ! !

!ChangeSelectorSendersStepWindow methodsFor: '*LiveTyping' stamp: 'HAW 6/Mar/2020, 1:50:15 am (UTC)'!
remove

	| selected |

	selected := model selection.
	selected ifNotNil: [ selected isValid ifTrue: [ super remove ]]! !

!ChangeSelectorSendersStepWindow class methodsFor: '*LiveTyping' stamp: 'HAW 22/Dec/2026, 3:38:20 pm (UTC)'!
openForActualScopeFrom: aChangeSelectorWithActualScopeApplier

	| window label |

	label := 'Senders of #', aChangeSelectorWithActualScopeApplier oldSelector, ' to Refactor'.

	window := self
		openMessageList: (self methodReferencesOf: aChangeSelectorWithActualScopeApplier senders)
		label: label
		sentImplementors: aChangeSelectorWithActualScopeApplier implementors
		selector: aChangeSelectorWithActualScopeApplier oldSelector.

	window initializeFrom: aChangeSelectorWithActualScopeApplier.

	^window

! !

!InnerTextMorph methodsFor: '*LiveTyping' stamp: 'HAW 9/Jan/2026, 7:03:41 pm (UTC)'!
balloonText

	^self activeHand 
		ifNil: [ 'Cannot show the types because the active hand is nil' asText ]
		ifNotNil: [ :activeHand | | localMousePosition mousePositionInText ballonTypeInfo |
		
			localMousePosition := self internalizeFromWorld: activeHand location translation.
			mousePositionInText := self positionInTextOf: localMousePosition.
			ballonTypeInfo := editor balloonTypeInfoAt: mousePositionInText.
			
			ballonTypeInfo ]
! !

!InnerTextMorph methodsFor: '*LiveTyping' stamp: 'HAW 11/Jul/2022, 11:04:11 pm (UTC)'!
wantsBalloon

	^self shouldShowBalloonHelp and: [ Preferences at: #balloonHelpEnabled ]! !

!TextEditor methodsFor: '*LiveTyping' stamp: 'HAW 11/Jul/2019, 7:18:54 pm (UTC)'!
balloonTypeInfoAt: mouseInTextPosition

	^''! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 2/Apr/2019, 1:09:16 pm (UTC)'!
actualImplementorsOfIt
	self
		withMethodNodeAndClassDo: [ :methodNode :class |
			BrowseActualImplementors browseOf: methodNode definedIn: class withCursorAt: self startIndex in: morph ]
		ifErrorsParsing: [ :anError | morph flash ].

		! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 18/Feb/2019, 10:06:39 pm (UTC)'!
actualImplementorsOfIt: aKeyboardEvent

	self actualImplementorsOfIt.
	^true! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 16/Jul/2019, 8:44:22 pm (UTC)'!
actualLocalImplementorsOfIt

	self
		withMethodNodeAndClassDo: [ :methodNode :class |
			BrowseActualLocalImplementors browseOf: methodNode definedIn: class withCursorAt: self startIndex in: morph ]
		ifErrorsParsing: [ :anError | morph flash ].

		! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 2/Apr/2019, 1:18:33 pm (UTC)'!
actualLocalImplementorsOfIt: aKeyboardEvent

	self actualLocalImplementorsOfIt.
	^true! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 18/Feb/2019, 10:06:43 pm (UTC)'!
actualSendersOfIt

	self
		withMethodNodeAndClassDo: [ :methodNode :class |
			BrowseActualSenders browseOf: methodNode definedIn: class withCursorAt: self startIndex in: morph ]
		ifErrorsParsing: [ :anError | morph flash ].



! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 18/Feb/2019, 10:06:46 pm (UTC)'!
actualSendersOfIt: aKeyboardEvent

	self actualSendersOfIt.
	^true! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 11/Jul/2019, 8:20:41 pm (UTC)'!
balloonTypeInfoAt: mousePositionInText

	^self isEditingClassDefinition
		ifTrue: [ self balloonTypeInfoOfInstanceVariableAt: mousePositionInText ]
		ifFalse: [ self balloonTypeInfoInMethodAt: mousePositionInText ]! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 18/Dec/2026, 7:24:33 pm (UTC)'!
balloonTypeInfoFor: aLiveType

	"The new line avoids the word wrapping of the balloon"

	^(aLiveType printStringListingUpTo: 5), String newLineString! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 8/Nov/2026, 11:18:53 pm (UTC)'!
balloonTypeInfoInMethodAt: mousePositionInText

	^self
		withMethodNodeAndClassDo: [ :methodNode :class |
			methodNode
				withParseNodeIncluding: mousePositionInText
				do: [ :aNodeUnderCursor | self balloonTypeInfoOf: aNodeUnderCursor in: methodNode definedAt: class ]
				ifAbsent: [
					mousePositionInText <= methodNode selectorLastPosition
						ifTrue: [ self balloonTypeInfoOf: methodNode in: methodNode definedAt: class ]
						ifFalse: [ nil ]]]
		ifErrorsParsing: [ :anError | 'Cannot show types becuase it cannot parse the code' ]


! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 18/Dec/2026, 7:24:33 pm (UTC)'!
balloonTypeInfoOf: aNodeUnderCursor in: methodNode definedAt: class

	^[ self balloonTypeInfoFor: (ParseNodeTypesDisplay of: aNodeUnderCursor in: methodNode definedAt: class) liveType ]
		on: MethodNotAnnotatingTypes
		do: [ :anError | 'Could not get type because: ', anError messageText ]! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 17/Dec/2026, 10:25:41 pm (UTC)'!
balloonTypeInfoOfInstanceVariableAt: mousePositionInText

	^self
		balloonTypeInfoOfInstanceVariableNamed: (self wordAt: mousePositionInText) asString
		in: self codeProvider selectedClass! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 18/Dec/2026, 7:24:58 pm (UTC)'!
balloonTypeInfoOfInstanceVariableNamed: anInstanceVariableName in: aClass

	| liveType |

	liveType := aClass
		liveTypeOfInstanceVariableNamed: anInstanceVariableName
		ifAbsent: [ ^anInstanceVariableName, ' not found in ', aClass name ].

	^self balloonTypeInfoFor: liveType! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 15/Apr/2019, 5:45:54 pm (UTC)'!
showSelectionTypeInfo

	self isEditingClassDefinition
		ifTrue: [ self showTypeInfoOfInstanceVariable ]
		ifFalse: [ self showSelectionTypeInfoInMethod ]! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 29/Nov/2018, 10:16:35 pm (UTC)'!
showSelectionTypeInfo: aKeyboardEvent

	self showSelectionTypeInfo.
	^true! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 15/Apr/2019, 5:46:13 pm (UTC)'!
showSelectionTypeInfoInMethod

	self
		withMethodNodeAndClassDo: [ :methodNode :class | | cursorPosition |
			cursorPosition := self startIndex.
			methodNode
				withParseNodeIncluding: cursorPosition
				do: [ :aNodeUnderCursor | self showTypeInfoOf: aNodeUnderCursor in: methodNode definedAt: class ]
				ifAbsent: [
					cursorPosition <= methodNode selectorLastPosition
						ifTrue: [ self showTypeInfoOf: methodNode in: methodNode definedAt: class ]
						ifFalse: [ morph flash ]]]
		ifErrorsParsing: [ :anError | morph flash ]

! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 27/Mar/2019, 2:03:13 pm (UTC)'!
showTypeInfoOf: aNodeUnderCursor in: methodNode definedAt: class

	[ (ParseNodeTypesDisplay of: aNodeUnderCursor in: methodNode definedAt: class) show ]
		on: MethodNotAnnotatingTypes
		do: [ :anError | self inform: anError messageText ]
! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 15/Apr/2019, 7:03:36 pm (UTC)'!
showTypeInfoOfInstanceVariable

	| instVarName typeInfo |

	instVarName := self wordUnderCursor asString.
	typeInfo := self codeProvider selectedClass typeInfoOfInstanceVariableNamed: instVarName ifAbsent: [^morph flash].

	^(InstanceVariableTypesDisplay typeInfo: typeInfo) showTypes
! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 10/Aug/2019, 9:42:22 pm (UTC)'!
typeCheckMethod

	self hasUnacceptedEdits ifTrue: [ ^self inform: 'The method can not be typed check because source code is not saved' ].

	self codeProvider typeCheckMethod.
! !

!SmalltalkEditor methodsFor: '*LiveTyping' stamp: 'HAW 10/Aug/2019, 9:42:30 pm (UTC)'!
typeCheckMethod: aKeyboardEvent

	self typeCheckMethod.
	^true! !

!MethodReference methodsFor: '*LiveTyping' stamp: 'HAW 6/Mar/2019, 11:10:57 pm (UTC)'!
actualSendersOf: aCompiledMethod

	^self compiledMethod actualSendersOf: aCompiledMethod ! !

!MethodReference methodsFor: '*LiveTyping' stamp: 'HAW 1/Dec/2018, 3:04:16 pm (UTC)'!
classAndSelector

	^String streamContents: [:stream | self printClassAndSelectorOn: stream ]! !

!MethodReference methodsFor: '*LiveTyping' stamp: 'HAW 17/Jan/2019, 1:46:27 pm (UTC)'!
doesOnlySurelySend: aCompiledMethod

	^self compiledMethod doesOnlySurelySend: aCompiledMethod ! !

!MethodReference methodsFor: '*LiveTyping' stamp: 'HAW 18/Jul/2019, 8:50:22 pm (UTC)'!
isAnnotatingTypes

	^self compiledMethod isAnnotatingTypes ! !

!MethodReference methodsFor: '*LiveTyping' stamp: 'HAW 21/Aug/2019, 2:28:24 am (UTC)'!
isPossibleSender

	^false! !

!MethodReference methodsFor: '*LiveTyping' stamp: 'HAW 9/Aug/2019, 10:10:51 pm (UTC)'!
isPrimitive

	^self compiledMethod isPrimitive ! !

!MethodReference methodsFor: '*LiveTyping' stamp: 'HAW 8/Feb/2019, 9:26:41 pm (UTC)'!
liveTypingAutoCompleterDocumentation

	^self compiledMethod liveTypingAutoCompleterDocumentation! !

!MethodReference methodsFor: '*LiveTyping' stamp: 'HAW 13/Mar/2019, 11:16:33 pm (UTC)'!
methodReference

	^self! !

!MethodReference methodsFor: '*LiveTyping' stamp: 'HAW 19/Jul/2019, 8:40:57 pm (UTC)'!
primitive

	^self compiledMethod primitive! !

!MethodReference methodsFor: '*LiveTyping' stamp: 'HAW 28/Mar/2019, 8:55:15 pm (UTC)'!
rangesOf: aSentSelector whenSendTo: aReceiverTypes

	| compiledMethod |

	compiledMethod := self compiledMethodIfAbsent: [ ^#() ].
	^compiledMethod sureMessageSendsRangesOf: aSentSelector whenSendTo: aReceiverTypes
! !

!MethodReference methodsFor: '*LiveTyping' stamp: 'HAW 22/Dec/2026, 1:13:03 pm (UTC)'!
rangesOfSendsOfAll: sentImplementors

	| compiledMethod |

	compiledMethod := self compiledMethodIfAbsent: [ ^#() ].

	^compiledMethod sureMessageSendsRangesOfAll: sentImplementors! !

!MethodReference methodsFor: '*LiveTyping' stamp: 'HAW 18/Jul/2019, 8:10:59 pm (UTC)'!
sourceCodeRange

	^#()! !

!MethodReference methodsFor: '*LiveTyping' stamp: 'HAW 13/Mar/2019, 7:50:41 pm (UTC)'!
stringVersion: aString

	stringVersion := aString ! !

!MethodReference methodsFor: '*LiveTyping' stamp: 'HAW 18/Jul/2019, 8:56:39 pm (UTC)'!
typeCheck

	^self compiledMethod typeCheck ! !

!PseudoClass methodsFor: '*LiveTyping' stamp: 'HAW 28/Oct/2019, 3:47:36 am (UTC)'!
typeInfoOfInstanceVariableNamed: anInstVarName ifAbsent: aBlock

	^aBlock value! !

!MessageNodeReference methodsFor: '*LiveTyping-Refactoring' stamp: 'HAW 11/Jun/2022, 10:24:06 pm (UTC)'!
asPossibleMessageNodeReference

	^PossibleMessageNodeReference
		messageNode: messageNode
		selector: selector
		class: classReference
		completeSourceRange: completeSourceRange.! !

!MessageNodeReference methodsFor: '*LiveTyping-Refactoring' stamp: 'FB 19/Mar/2022, 10:13:52 pm (UTC)'!
isPossibleMessageSend

	"Implements polymorphism with PossbileMessageNodeReference"

	^false! !

!ScopedRefactoring class methodsFor: '*LiveTyping' stamp: 'HAW 16/Sep/2026, 12:00:08 am (UTC)'!
addActualImplementorsOf: anOldSelector forTypes: receiverTypes to: implementors andActualSendersTo: senders inSystem: aSystem

	| actualImplementors actualSendersCollector |

	receiverTypes do: [ :aType |
		actualImplementors := (aSystem actualImplementorsOf: anOldSelector in: aType)
			collect: [ :anImplementor | anImplementor compiledMethodIfAbsent: [ anImplementor ]].
		implementors addAll: actualImplementors ].

	actualSendersCollector := MultiImplementorsActualMessageSendsCollector for: implementors.
	actualSendersCollector value.

	senders addAll: actualSendersCollector messageList.

	! !

!ScopedRefactoring class methodsFor: '*LiveTyping' stamp: 'HAW 15/Sep/2026, 11:59:54 pm (UTC)'!
addActualImplementorsOf: anOldSelector in: aPotentialClassToRefactor to: implementors andActualSendersTo: senders inSystem: aSystem

	self
		addActualImplementorsOf: anOldSelector
		forTypes: { aPotentialClassToRefactor }
		to: implementors
		andActualSendersTo: senders
		inSystem: aSystem ! !

!ScopedRefactoring class methodsFor: '*LiveTyping' stamp: 'HAW 22/Dec/2026, 3:35:15 pm (UTC)'!
addActualImplementorsOf: anOldSelector sentTo: aLiveType to: implementors andActualSendersTo: senders inSystem: aSystem

	self
		addActualImplementorsOf: anOldSelector
		forTypes: (aLiveType classesToRefactorImplementorsOf: anOldSelector)
		to: implementors
		andActualSendersTo: senders
		inSystem: aSystem! !

!ChangeSelector class methodsFor: '*LiveTyping-pre-conditions' stamp: 'HAW 2/Jan/2020, 9:52:20 am (UTC)'!
assertReceiverTypesOfAll: aCollectionOfSenders areIncludedInAllTypesOf: aCollectionOfImplementors

	| messageSendsWithInvalidReceiverTypes |

	messageSendsWithInvalidReceiverTypes := (ReceiverTypesOfMessageSendsConform
		from: aCollectionOfSenders to: aCollectionOfImplementors) value.
	messageSendsWithInvalidReceiverTypes ifNotEmpty: [
		self signalReceiverTypesNotIncludedInImplementorTypes: messageSendsWithInvalidReceiverTypes ].! !

!ChangeSelector class methodsFor: '*LiveTyping-exceptions' stamp: 'HAW 17/Aug/2019, 6:33:33 pm (UTC)'!
errorDescriptionForReceiverTypesNotIncludedInImplementorTypes: messageSendsWithInvalidReceiverTypes

	^String streamContents: [ :stream |
		stream nextPutAll: 'There are receiver types of message sends not included in implementor types'; newLine.
		messageSendsWithInvalidReceiverTypes do: [ :array |
			array first printClassAndSelectorOn: stream.
			stream
				nextPutAll: ' - Message send: ';
				print: array second;
				nextPutAll: ' - Types: ';
				nextPutAll: array third asCommaSeparated: [ :type | stream nextPutAll: type name ];
				newLine]]
		 ! !

!ChangeSelector class methodsFor: '*LiveTyping-exceptions' stamp: 'HAW 17/Aug/2019, 6:33:50 pm (UTC)'!
signalReceiverTypesNotIncludedInImplementorTypes: messageSendsWithInvalidReceiverTypes

	CanNotChangeSelectorWithNotIncludedTypes signalWith: messageSendsWithInvalidReceiverTypes
		! !

!MoveToInstanceOrClassMethod methodsFor: '*LiveTyping' stamp: 'HAW 16/Sep/2026, 12:50:09 pm (UTC)'!
actualSendsIn: aMethodNode withPossibleMessageSends: aBoolean

	| actualSends |

	actualSends := aMethodNode
		actualMessageSendNodesOfAll: implementors
		ifAbsent: [ #() ]
		withPossibleMessageSends: aBoolean.

	^actualSends reject: [ :aSend | aSend isCascade ]! !

!MoveToInstanceOrClassMethod class methodsFor: '*LiveTyping' stamp: 'HAW 16/Sep/2026, 12:50:09 pm (UTC)'!
for: aMethodToMove implementors: someImplementors senders: someSenders withPossibleMessageSends: aBoolean

	^self
		for: aMethodToMove
		implementors: someImplementors
		senders: someSenders
		redirecting: [ :aMethodNode :aSender :aMove |
			aMove actualSendsIn: aMethodNode withPossibleMessageSends: aBoolean ]! !

!ScopedRefactoringApplier methodsFor: '*LiveTyping' stamp: 'HAW 14/May/2025, 2:51:04 pm (UTC)'!
actualScopeOptionLabels

	^{ 'Actual/Possible Scope'. 'Actual Scope' } ! !

!ScopedRefactoringApplier methodsFor: '*LiveTyping' stamp: 'HAW 14/May/2025, 2:53:24 pm (UTC)'!
canNotRefactorWithIncompleteTypeInfo

	self
		inform: 'Can not apply the refactoring because there are errors getting receiver types';
		endRequest ! !

!ScopedRefactoringApplier methodsFor: '*LiveTyping' stamp: 'HAW 14/May/2025, 2:53:46 pm (UTC)'!
canNotRefactorWithoutTypeInfo

	self
		inform: 'Can not apply the refactoring because there is no receiver type information';
		endRequest ! !

!ScopedRefactoringApplier methodsFor: '*LiveTyping' stamp: 'HAW 14/May/2025, 2:52:23 pm (UTC)'!
isActualScopeChoice

	^scopeChoice isNil or: [ scopeChoice >= 6 ]! !

!ChangeSelectorApplier methodsFor: '*LiveTyping' stamp: 'HAW 17/Aug/2019, 11:37:12 pm (UTC)'!
actualImplementorsAndSenders

	self isOnMessageSend
		ifTrue: [ self actualImplementorsAndSendersWhenOnMessageSend ]
		ifFalse: [ self actualImplementorsAndSendersWhenNotOnMessageSend ]
! !

!ChangeSelectorApplier methodsFor: '*LiveTyping' stamp: 'HAW 2/Jan/2020, 12:52:02 am (UTC)'!
actualImplementorsAndSendersWhenNotOnMessageSend

	self refactoringClass
		addActualImplementorsOf: oldSelector
		in: selectedClass
		to: implementors
		andActualSendersTo: senders
		inSystem: Smalltalk! !

!ChangeSelectorApplier methodsFor: '*LiveTyping' stamp: 'HAW 22/Dec/2026, 3:36:27 pm (UTC)'!
actualImplementorsAndSendersWhenOnMessageSend

	| incompleteTypeInfo receiverLiveType |

	incompleteTypeInfo := Set new.
	receiverLiveType := self messageNode receiverOrCascadeReceiver
		liveTypeIn: selectedClass>>self selectedSelector addingIncompleteTypeInfoTo: incompleteTypeInfo.

	receiverLiveType classes isEmpty ifTrue: [ self canNotRefactorWithoutTypeInfo ].
	incompleteTypeInfo notEmpty ifTrue: [ self canNotRefactorWithIncompleteTypeInfo ].

	self refactoringClass
		addActualImplementorsOf: oldSelector
		sentTo: receiverLiveType
		to: implementors
		andActualSendersTo: senders
		inSystem: Smalltalk! !

!ChangeSelectorApplier methodsFor: '*LiveTyping' stamp: 'HAW 31/Dec/2019, 5:42:40 pm (UTC)'!
filterSenders

	senders := (senders
		select: [ :aMethodReference | aMethodReference isValid and: [ self shouldKeepIfPossibleSender: aMethodReference]]
		thenCollect: [ :aMethodReference | aMethodReference compiledMethod ]) asIdentitySet ! !

!ChangeSelectorApplier methodsFor: '*LiveTyping' stamp: 'HAW 16/Apr/2024, 3:52:07 pm (UTC)'!
handleCanNotChangeSelectorWithNotIncludedTypes: anError

	| errorIcon messageSendWithInvalidReceiverType selection selectionMenu |

	errorIcon := Theme current closeIcon.
	selectionMenu := PopUpMenu
		labelArray: anError messageSendsWithInvalidReceiverTypesAsLabels
		lines: #()
		icons: ((1 to: anError messageSendsWithInvalidReceiverTypes size) collect: [ :aNumber | errorIcon ]).

	selection := selectionMenu startUpWithCaption: anError messageText.
	selection = 0 ifFalse: [
		messageSendWithInvalidReceiverType := anError messageSendsWithInvalidReceiverTypes at: selection.
		MethodSetWindow
			openMessageList: (Array with: (MethodReference method: messageSendWithInvalidReceiverType first))
			label: 'Missing implementor types: ', messageSendWithInvalidReceiverType third asCommaStringAnd
			autoSelect: (String streamContents: [ :stream | messageSendWithInvalidReceiverType second printOn: stream indent: 0 ])].

	self endRequest
! !

!ChangeSelectorApplier methodsFor: '*LiveTyping' stamp: 'HAW 18/Aug/2019, 1:15:20 am (UTC)'!
isOnMessageSend

	^self messageNode notNil! !

!ChangeSelectorApplier methodsFor: '*LiveTyping' stamp: 'HAW 17/Aug/2019, 11:33:43 pm (UTC)'!
isWithPossibleMessageSends

	^scopeChoice = 6! !

!ChangeSelectorApplier methodsFor: '*LiveTyping' stamp: 'HAW 17/Aug/2019, 11:39:02 pm (UTC)'!
messageNode

	self subclassResponsibility ! !

!ChangeSelectorApplier methodsFor: '*LiveTyping' stamp: 'HAW 17/Aug/2019, 11:39:15 pm (UTC)'!
selectedSelector

	self subclassResponsibility ! !

!ChangeSelectorApplier methodsFor: '*LiveTyping' stamp: 'HAW 31/Dec/2019, 5:42:30 pm (UTC)'!
shouldKeepIfPossibleSender: aMethodReference

	^ aMethodReference isPossibleSender not or: [ self isWithPossibleMessageSends ]! !
LiveTyping initialize!
InlineMethodWithActualScopeApplier initialize!

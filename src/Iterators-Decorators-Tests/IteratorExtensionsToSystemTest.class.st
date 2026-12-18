Class {
	#name : 'IteratorExtensionsToSystemTest',
	#superclass : 'TestCase',
	#category : 'Iterators-Decorators-Tests-Core',
	#package : 'Iterators-Decorators-Tests',
	#tag : 'Core'
}

{ #category : 'tests' }
IteratorExtensionsToSystemTest >> testBlockClosureCollectIt [
	| block iterator |
	block := [ :x | x + 1  ].
	iterator := block collectIt.
	
	self assert: iterator class equals: CollectIterator.
	self assert: iterator block equals: block
]

{ #category : 'tests' }
IteratorExtensionsToSystemTest >> testBlockClosureRejectIt [
	| block iterator |
	block := [ :x | true ].
	iterator := block rejectIt.

	self assert: iterator class equals: SelectIterator.
	self deny: iterator block equals: block.

	self deny: (iterator block value: #foo)	"Ensure that the block is negated."
]

{ #category : 'tests' }
IteratorExtensionsToSystemTest >> testBlockClosureSelectIt [
	| block iterator |
	block := [ :x | x = 1 ].
	iterator := block selectIt.
	
	self assert: iterator class equals: SelectIterator.
	self assert: iterator block equals: block
]

{ #category : 'tests' }
IteratorExtensionsToSystemTest >> testCollectionClassDecorate [
	self assert: ((1 to: 10) iterator outputTo: Array) equals: #(1 2 3 4 5 6 7 8 9 10).
]

{ #category : 'tests' }
IteratorExtensionsToSystemTest >> testCollectionDecorate [
	| col |
	col := OrderedCollection new.
	self assert: ((1 to: 10) iterator outputTo: col) equals: #(1 2 3 4 5 6 7 8 9 10) asOrderedCollection.
]

{ #category : 'tests' }
IteratorExtensionsToSystemTest >> testSymbolCollectIt [
	| symbol iterator |
	symbol := #squared.
	iterator := symbol collectIt.
	
	self assert: iterator class equals: CollectIterator.
	self assert: iterator block equals: symbol
]

{ #category : 'tests' }
IteratorExtensionsToSystemTest >> testSymbolRejectIt [
	| symbol iterator |
	symbol := #odd.
	iterator := symbol rejectIt.

	self assert: iterator class equals: SelectIterator.
	self deny: iterator block equals: symbol.

	self deny: (iterator block value: 1)	"Ensure that the block is negated."
]

{ #category : 'tests' }
IteratorExtensionsToSystemTest >> testSymbolSelectIt [
	| symbol iterator |
	symbol := #odd.
	iterator := symbol selectIt.
	
	self assert: iterator class equals: SelectIterator.
	self assert: iterator block equals: symbol
]

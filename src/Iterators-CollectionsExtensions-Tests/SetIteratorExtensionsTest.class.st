Class {
	#name : 'SetIteratorExtensionsTest',
	#superclass : 'TestCase',
	#instVars : [
		'set'
	],
	#category : 'Iterators-CollectionsExtensions-Tests-Core',
	#package : 'Iterators-CollectionsExtensions-Tests',
	#tag : 'Core'
}

{ #category : 'running' }
SetIteratorExtensionsTest >> setUp [
	super setUp.
	set := #(1 2 3) asSet.
]

{ #category : 'tests' }
SetIteratorExtensionsTest >> testIterator [
	self assertCollection: (set iterator upToEndAs: Array) equals: (set collect: #yourself as: Array)
]

{ #category : 'tests' }
SetIteratorExtensionsTest >> testIteratorEmptySet [
	| emptySet |
	emptySet := Set new.
	self assert: emptySet iterator class equals: IteratorWithCollectionAPI.
	self assert: emptySet iterator decoratedIterator class equals: NullIterator.
	self assert: (emptySet iterator upToEndAs: Array) isEmpty.
]

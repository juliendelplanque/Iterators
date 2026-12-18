"
I am an iterator decorator that walks the decorated iterator through an internal iterator. My subclasses implement `buildInternalIterator`, which builds that internal iterator. I rebuild it when the decorated iterator changes, as `shouldRebuildInternalIterator` says.

## Variables

### Instance variables

- **iteratorToDecorateWhenPossible** (`Iterator`): the iterator I decorate, as set by `decoratedIterator:`.
- **internalIterator** (`Iterator`): the internal iterator built from the decorated iterator. It is nil until it is built.
"
Class {
	#name : 'IteratorDecoratorWithInternalIterator',
	#superclass : 'IteratorDecorator',
	#instVars : [
		'iteratorToDecorateWhenPossible',
		'internalIterator'
	],
	#category : 'Iterators-Decorators-Decorators',
	#package : 'Iterators-Decorators',
	#tag : 'Decorators'
}

{ #category : 'testing' }
IteratorDecoratorWithInternalIterator class >> isAbstract [
	"Answer true for the abstract root of the hierarchy, which is never instantiated."

	^ self == IteratorDecoratorWithInternalIterator
]

{ #category : 'private' }
IteratorDecoratorWithInternalIterator >> buildInternalIterator [
	^ self subclassResponsibility
]

{ #category : 'accessing' }
IteratorDecoratorWithInternalIterator >> decoratedIterator [
	"Here we lie so the clients do not realise we use multiple iterators internally."
	internalIterator ifNil: [ ^ nil ].
	^ [ (internalIterator decoratedIteratorsIterator decoratedBy: [ :iterator | 
			iterator = iteratorToDecorateWhenPossible ] detectIt) next
	] on: IteratorIsAtEnd do: [ nil ]
]

{ #category : 'accessing' }
IteratorDecoratorWithInternalIterator >> decoratedIterator: anIterator [
	iteratorToDecorateWhenPossible := anIterator.
	self resetInternalIteratorIfPossible.
	internalIterator ifNotNil: [ 
		internalIterator decoratedIteratorsIterator last decoratedIterator: anIterator ].
	^ super decoratedIterator: internalIterator
]

{ #category : 'testing' }
IteratorDecoratorWithInternalIterator >> hasNext [
	^ internalIterator hasNext
]

{ #category : 'accessing' }
IteratorDecoratorWithInternalIterator >> next [
	^ internalIterator next
]

{ #category : 'accessing' }
IteratorDecoratorWithInternalIterator >> peek [
	^ internalIterator peek
]

{ #category : 'private' }
IteratorDecoratorWithInternalIterator >> resetInternalIteratorIfPossible [
	internalIterator := nil.
	self shouldRebuildInternalIterator ifFalse: [ ^ self ].
	internalIterator := self buildInternalIterator
]

{ #category : 'private' }
IteratorDecoratorWithInternalIterator >> shouldRebuildInternalIterator [
	^ true
]

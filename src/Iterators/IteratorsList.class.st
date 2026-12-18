"
I am a list of iterators that I combine with `&` and `|`. The `&` message adds an iterator to me, and `|` answers an `IteratorsWrapper` that holds me.

## Variables

### Instance variables

- **iterators** (`Collection` of `Iterator`): the iterators that I hold, in the order they were added.
"
Class {
	#name : 'IteratorsList',
	#superclass : 'Object',
	#instVars : [
		'iterators'
	],
	#category : 'Iterators-Wrappers',
	#package : 'Iterators',
	#tag : 'Wrappers'
}

{ #category : 'adding' }
IteratorsList >> add: anIterator [
	self iterators add: anIterator
]

{ #category : 'initialization' }
IteratorsList >> initialize [
	super initialize.
	self iterators: OrderedCollection new.
]

{ #category : 'accessing' }
IteratorsList >> iterator [
	"Returns an iterator that iterates on the iterators I hold."
	^ self iterators basicIterator
]

{ #category : 'accessing' }
IteratorsList >> iterators [
	^ iterators
]

{ #category : 'accessing' }
IteratorsList >> iterators: anObject [
	iterators := anObject
]

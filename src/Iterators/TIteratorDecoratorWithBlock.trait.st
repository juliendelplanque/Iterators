"
I am a trait for the iterator decorators that hold a block, such as `SelectIterator` and `UntilIterator`. I keep the block and print it with the decorator.

## Variables

### Instance variables

- **block** (`BlockClosure`): the block that the decorator applies to its elements.
"
Trait {
	#name : 'TIteratorDecoratorWithBlock',
	#instVars : [
		'block'
	],
	#category : 'Iterators-Traits',
	#package : 'Iterators',
	#tag : 'Traits'
}

{ #category : 'instance creation' }
TIteratorDecoratorWithBlock classSide >> block: aBlock [
	^ self new
		block: aBlock;
		yourself
]

{ #category : 'accessing' }
TIteratorDecoratorWithBlock >> block [
	^ block
]

{ #category : 'accessing' }
TIteratorDecoratorWithBlock >> block: anObject [
	block := anObject
]

{ #category : 'printing' }
TIteratorDecoratorWithBlock >> printOn: aStream [
	super printOn: aStream.
	aStream nextPut: $(.
	self block printOn: aStream.
	aStream nextPut: $).
]

"
I am an iterator that combines the next elements of the iterators I wrap with a block. The block receives one argument for each wrapped iterator.

## Variables

### Instance variables

- **block** (`BlockClosure`): the block that combines the elements.
"
Class {
	#name : 'IteratorsMerger',
	#superclass : 'IteratorsWrapper',
	#traits : 'TIteratorDecoratorWithBlock',
	#classTraits : 'TIteratorDecoratorWithBlock classTrait',
	#category : 'Iterators-Wrappers',
	#package : 'Iterators',
	#tag : 'Wrappers'
}

{ #category : 'accessing' }
IteratorsMerger >> next [
	^ self block valueWithArguments: super next
]

{ #category : 'accessing' }
IteratorsMerger >> peek [
	^ self block valueWithArguments: super peek
]

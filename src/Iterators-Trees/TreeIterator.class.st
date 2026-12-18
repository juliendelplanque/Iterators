"
I am an abstract iterator to traverse a tree.

My subclasses define concrete walks on a tree.

I store the #root of the tree and a block to access children of any node reached (#childrenBlock).
"
Class {
	#name : 'TreeIterator',
	#superclass : 'Iterator',
	#instVars : [
		'root',
		'childrenBlock'
	],
	#category : 'Iterators-Trees-Core',
	#package : 'Iterators-Trees',
	#tag : 'Core'
}

{ #category : 'testing' }
TreeIterator class >> isAbstract [
	"Answer true for the abstract root of the hierarchy, which is never instantiated."

	^ self == TreeIterator
]

{ #category : 'instance creation' }
TreeIterator class >> root: anObject childrenBlock: aBlock [
	^ self new
		initializeForRoot: anObject childrenBlock: aBlock;
		yourself
]

{ #category : 'initialization' }
TreeIterator >> initializeForRoot: anObject childrenBlock: aBlock [
	root := anObject.
	childrenBlock := aBlock
]

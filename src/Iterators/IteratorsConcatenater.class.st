"
I am an iterator that concatenates the iterators I wrap: I answer the elements of each wrapped iterator in turn. My subclass of `IteratorsWrapper` only changes how the next element is read.
"
Class {
	#name : 'IteratorsConcatenater',
	#superclass : 'IteratorsWrapper',
	#category : 'Iterators-Wrappers',
	#package : 'Iterators',
	#tag : 'Wrappers'
}

{ #category : 'accessing' }
IteratorsConcatenater >> next [
	^ (self wrappedIterators iterator outputTo: #hasNext selectIt) peek next
]

{ #category : 'accessing' }
IteratorsConcatenater >> peek [
	^ (self wrappedIterators iterator outputTo: #hasNext selectIt) peek peek
]

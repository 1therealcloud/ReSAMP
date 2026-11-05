.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _ZN6CTimer6ResumeEv:near
extern _ZN6CTimer7SuspendEv:near
extern _ZN9CPathFind16LoadPathFindDataEP8RwStreami:near
extern aDataPathsNodes:byte
extern gString:byte
extern sprintf:near
public _ZN9CPathFind16LoadPathFindDataEi
.text segment byte public use32 'CODE'
_ZN9CPathFind16LoadPathFindDataEi:
push ebx
push esi
push edi
mov edi, ecx
call near ptr _ZN6CTimer7SuspendEv
mov ebx, dword ptr [esp + 010h]
push ebx
push offset aDataPathsNodes
push offset gString
call near ptr sprintf
push offset gString
push 1
push 2
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
add esp, 018h
mov esi, eax
push ebx
push esi
mov ecx, edi
call near ptr _ZN9CPathFind16LoadPathFindDataEP8RwStreami
push 0
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 8
call near ptr _ZN6CTimer6ResumeEv
pop edi
pop esi
pop ebx
ret 4
.text ends
end

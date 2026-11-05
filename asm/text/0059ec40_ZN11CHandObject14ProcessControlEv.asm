.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN9CPhysical12RemoveAndAddEv:near
extern _eh_handler_59ec40:near
public _ZN11CHandObject14ProcessControlEv
.text segment byte public use32 'CODE'
_ZN11CHandObject14ProcessControlEv:
push -1
push offset _eh_handler_59ec40
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 048h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 017Ch]
mov eax, dword ptr [eax + 018h]
push eax
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
push eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
mov ecx, dword ptr [esi + 0180h]
add esp, 8
shl ecx, 6
add eax, ecx
push 0
push eax
lea ecx, [esp + 0Ch]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov ecx, dword ptr [esi + 014h]
lea edx, [esp + 4]
push edx
mov dword ptr [esp + 058h], 0
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 4]
mov dword ptr [esp + 054h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov eax, dword ptr [esi + 01Ch]
or eax, 020h
mov ecx, esi
mov dword ptr [esi + 01Ch], eax
call near ptr _ZN9CPhysical12RemoveAndAddEv
mov ecx, dword ptr [esp + 04Ch]
pop esi
mov dword ptr fs:[0], ecx
add esp, 054h
ret
.text ends
end

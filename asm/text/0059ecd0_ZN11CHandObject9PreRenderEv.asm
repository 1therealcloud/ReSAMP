.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN7CEntity13UpdateRpHAnimEv:near
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern _eh_handler_59ecd0:near
public _ZN11CHandObject9PreRenderEv
public loc_59ed89
public loc_59edbd
public loc_59edfb
public loc_59ee05
public loc_59ee09
public loc_59ee24
public loc_59ee52
public loc_59ee5a
.text segment byte public use32 'CODE'
_ZN11CHandObject9PreRenderEv:
push -1
push offset _eh_handler_59ecd0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 060h
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 017Ch]
mov eax, dword ptr [eax + 018h]
push eax
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov ecx, dword ptr [edi + 017Ch]
mov esi, eax
add esp, 4
mov dword ptr [esp + 010h], esi
call near ptr _ZN7CEntity13UpdateRpHAnimEv
mov eax, dword ptr [edi + 017Ch]
mov ecx, dword ptr [eax + 01Ch]
or ecx, 0800000h
push esi
mov dword ptr [eax + 01Ch], ecx
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
mov ecx, dword ptr [edi + 0180h]
add esp, 4
shl ecx, 6
mov esi, eax
add esi, ecx
push 0
push esi
lea ecx, [esp + 028h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov ecx, dword ptr [edi + 014h]
lea edx, [esp + 020h]
push edx
mov dword ptr [esp + 074h], 0
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 020h]
mov dword ptr [esp + 070h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov eax, dword ptr [edi + 0180h]
mov cl, byte ptr [edi + 0188h]
inc eax
add esi, 040h
test cl, cl
je short loc_59ed89
mov byte ptr [edi + 0188h], 0
jmp near ptr loc_59ee24
loc_59ed89:
shl eax, 4
push ebx
push ebp
mov dword ptr [esp + 01Ch], 0
mov ebp, dword ptr [esp + 01Ch]
mov dword ptr [esp + 020h], 0
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 024h], 0
lea eax, [esi + 010h]
loc_59edbd:
mov edx, dword ptr [esp + 024h]
lea ebx, [eax + 010h]
mov dword ptr [ebx], ebp
mov dword ptr [ebx + 4], ecx
mov dword ptr [ebx + 8], edx
mov ebx, eax
mov dword ptr [ebx], ebp
mov dword ptr [ebx + 4], ecx
mov dword ptr [ebx + 8], edx
mov ebx, esi
mov dword ptr [ebx], ebp
mov dword ptr [ebx + 4], ecx
mov dword ptr [ebx + 8], edx
mov edx, dword ptr [esp + 018h]
mov edx, dword ptr [edx + 010h]
mov ebx, dword ptr [esp + 014h]
mov edx, dword ptr [edx + ebx*1 + 8]
test dl, 2
je short loc_59edfb
mov edx, dword ptr [esp + 010h]
inc edx
jmp short loc_59ee05
loc_59edfb:
test dl, 1
je short loc_59ee09
mov edx, dword ptr [esp + 010h]
dec edx
loc_59ee05:
mov dword ptr [esp + 010h], edx
loc_59ee09:
mov ebx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
add ebx, 010h
add esi, 040h
add eax, 040h
test edx, edx
mov dword ptr [esp + 014h], ebx
jge short loc_59edbd
pop ebp
pop ebx
loc_59ee24:
mov eax, dword ptr [edi + 017Ch]
mov ecx, dword ptr [eax + 012Ch]
mov eax, dword ptr [edi + 018h]
test eax, eax
mov dword ptr [edi + 012Ch], ecx
je short loc_59ee5a
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [edi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_59ee52
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_59ee5a
loc_59ee52:
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_59ee5a:
mov ecx, edi
call near ptr _ZN7CEntity13UpdateRwFrameEv
mov ecx, edi
call near ptr _ZN7CEntity13UpdateRpHAnimEv
mov ecx, dword ptr [esp + 068h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 06Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

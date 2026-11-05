.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleScratchHead@@QAE@XZ:near
extern CTaskSimpleHitWall__ctor:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN5CTasknwEj:near
extern _ZN7CVector12FromMultiplyERK7CMatrixRKS_:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _eh_handler_654a00:near
public CTask_86F334__m24
public loc_654a31
public loc_654a46
public loc_654a60
public loc_654a70
public loc_654a9a
public loc_654ad2
public loc_654b0a
public def_654A93
public jpt_654A93
.text segment byte public use32 'CODE'
CTask_86F334__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_654a00
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
test byte ptr [esi + 049h], 4
push edi
je short loc_654a70
mov edi, dword ptr [esi + 038h]
test edi, edi
jne short loc_654a46
mov eax, dword ptr [esp + 018h]
and dword ptr [eax + 0478h], 0FFFFFFBFh
loc_654a31:
xor eax, eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_654a46:
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_654a60
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_654a60:
mov edi, dword ptr [edi + 014h]
lea ecx, [esi + 03Ch]
push ecx
push edi
lea ecx, [esi + 014h]
call near ptr _ZN7CVector12FromMultiplyERK7CMatrixRKS_
loc_654a70:
mov ecx, dword ptr [esp + 018h]
mov edi, dword ptr [ecx + 0478h]
or edi, 040h
mov dword ptr [ecx + 0478h], edi
movsx edx, byte ptr [esi + 048h]
xor eax, eax
dec edx
cmp edx, 6
db 0Fh,087h,0AFh,00h,00h,00h ; ja 0x654b42
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x654b60]
dd offset jpt_654A93
loc_654a9a:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
db 0Fh,084h,079h,0FFh,0FFh,0FFh ; je 0x654a31
mov ecx, eax
call near ptr ??0CTaskSimpleScratchHead@@QAE@XZ
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_654ad2:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
db 0Fh,084h,041h,0FFh,0FFh,0FFh ; je 0x654a31
mov ecx, eax
call near ptr CTaskSimpleHitWall__ctor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_654b0a:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 2
db 0Fh,084h,09h,0FFh,0FFh,0FFh ; je 0x654a31
mov ecx, eax
call near ptr ??0CTaskSimpleScratchHead@@QAE@XZ
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
def_654A93:
and edi, 0FFFFFFBFh
mov dword ptr [ecx + 0478h], edi
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
mov edi, edi
jpt_654A93:
dd offset loc_654b0a
dd offset loc_654b0a
dd offset loc_654b0a
dd offset loc_654a9a
dd offset def_654A93
dd offset loc_654ad2
dd offset loc_654ad2
nop
nop
nop
nop
.text ends
end

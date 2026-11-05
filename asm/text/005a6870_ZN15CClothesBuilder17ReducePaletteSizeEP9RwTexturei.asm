.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PC_Scratch:byte
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z14RwRasterUnlockP8RwRaster:near
extern _Z19RwRasterLockPaletteP8RwRasteri:near
extern _Z21RwRasterUnlockPaletteP8RwRaster:near
extern _ZN10CMemoryMgr14LockScratchPadEv:near
extern _ZN10CMemoryMgr17ReleaseScratchPadEv:near
extern _ZN12COctTreeBase11FillPaletteEPh:near
extern _ZN12COctTreeBase14ReduceBranchesEi:near
extern _ZN12COctTreeBase4InitEi:near
extern _ZN12COctTreeBase6InsertEhhh:near
extern _ZN6CTimer6ResumeEv:near
extern _ZN6CTimer7SuspendEv:near
extern _ZN8COctTree12ShutdownPoolEv:near
extern _ZN8COctTree17FindNearestColourEhhh:near
extern _ZN8COctTree8InitPoolEPvi:near
extern unk_bc1290:byte
extern unk_bc12bc:byte
extern unk_c8e4c8:byte
public _ZN15CClothesBuilder17ReducePaletteSizeEP9RwTexturei
public loc_5a68d0
public loc_5a68e9
public loc_5a6910
public loc_5a6942
public loc_5a6958
public loc_5a6973
public loc_5a6986
public loc_5a6994
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder17ReducePaletteSizeEP9RwTexturei:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
mov esi, dword ptr [eax]
push edi
call near ptr _ZN6CTimer7SuspendEv
call near ptr _ZN10CMemoryMgr14LockScratchPadEv
push 2
push 0
push esi
call near ptr _Z12RwRasterLockP8RwRasterhi
mov edi, eax
push 2
push esi
mov dword ptr [esp + 028h], edi
call near ptr _Z19RwRasterLockPaletteP8RwRasteri
push 03C00h
push offset unk_c8e4c8
mov ebp, eax
call near ptr _ZN8COctTree8InitPoolEPvi
add esp, 01Ch
push 0100h
mov ecx, offset unk_bc1290
call near ptr _ZN12COctTreeBase4InitEi
mov ecx, dword ptr [esi + 010h]
imul ecx, dword ptr [esi + 018h]
xor ebx, ebx
test ecx, ecx
jle short loc_5a6910
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5a68d0:
movzx edx, byte ptr [edi]
mov cl, byte ptr [ebp + edx*4 + 3]
test cl, cl
lea eax, [ebp + edx*4]
jne short loc_5a68e9
mov dword ptr ds:[unk_bc12bc], 1
loc_5a68e9:
xor ecx, ecx
mov cl, byte ptr [eax + 2]
xor edx, edx
mov dl, byte ptr [eax + 1]
movzx eax, byte ptr [eax]
push ecx
mov ecx, offset unk_bc1290
push edx
push eax
call near ptr _ZN12COctTreeBase6InsertEhhh
mov ecx, dword ptr [esi + 010h]
imul ecx, dword ptr [esi + 018h]
inc edi
inc ebx
cmp ebx, ecx
jl short loc_5a68d0
loc_5a6910:
mov ebx, dword ptr [esp + 018h]
mov edx, 0100h
sub edx, ebx
push edx
mov ecx, offset unk_bc1290
call near ptr _ZN12COctTreeBase14ReduceBranchesEi
push offset PC_Scratch
mov ecx, offset unk_bc1290
call near ptr _ZN12COctTreeBase11FillPaletteEPh
mov eax, dword ptr [esi + 010h]
imul eax, dword ptr [esi + 018h]
xor ebx, ebx
test eax, eax
jle short loc_5a6986
loc_5a6942:
mov edi, dword ptr [esp + 014h]
movzx ecx, byte ptr [edi]
lea eax, [ebp + ecx*4]
mov cl, byte ptr [eax + 3]
test cl, cl
jne short loc_5a6958
xor eax, eax
jmp short loc_5a6973
loc_5a6958:
xor edx, edx
mov dl, byte ptr [eax + 2]
xor ecx, ecx
mov cl, byte ptr [eax + 1]
push edx
xor edx, edx
mov dl, byte ptr [eax]
push ecx
mov ecx, offset unk_bc1290
push edx
call near ptr _ZN8COctTree17FindNearestColourEhhh
loc_5a6973:
mov byte ptr [edi], al
mov eax, dword ptr [esi + 010h]
imul eax, dword ptr [esi + 018h]
inc edi
inc ebx
cmp ebx, eax
mov dword ptr [esp + 014h], edi
jl short loc_5a6942
loc_5a6986:
mov ecx, offset PC_Scratch
mov eax, ebp
sub ecx, ebp
mov edx, 0100h
loc_5a6994:
mov edi, dword ptr [ecx + eax*1]
mov dword ptr [eax], edi
add eax, 4
dec edx
jne short loc_5a6994
push esi
call near ptr _Z14RwRasterUnlockP8RwRaster
push esi
call near ptr _Z21RwRasterUnlockPaletteP8RwRaster
add esp, 8
call near ptr _ZN8COctTree12ShutdownPoolEv
call near ptr _ZN10CMemoryMgr17ReleaseScratchPadEv
pop edi
pop esi
pop ebp
pop ebx
jmp near ptr _ZN6CTimer6ResumeEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

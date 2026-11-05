.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern fVehicleLODDistance:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_ba6768:byte
public _ZN4CPad19StartShake_DistanceEshfff
public loc_53f9d6
public loc_53f9e5
public loc_53fa45
public loc_53fa60
.text segment byte public use32 'CODE'
_ZN4CPad19StartShake_DistanceEshfff:
mov al, byte ptr ds:[unk_ba6768]
test al, al
je near ptr loc_53fa60
mov al, byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE]
test al, al
jne near ptr loc_53fa60
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
push ebx
push ebp
push esi
push edi
je short loc_53f9d6
add eax, 030h
mov ebp, eax
mov ebx, eax
mov edi, eax
mov esi, eax
mov edx, eax
jmp short loc_53f9e5
loc_53f9d6:
mov eax, offset unk_b6f02c
mov ebp, eax
mov ebx, eax
mov edi, eax
mov esi, eax
mov edx, eax
loc_53f9e5:
fld dword ptr [edx + 8]
fsub dword ptr [esp + 024h]
fld dword ptr [esi + 8]
fsub dword ptr [esp + 024h]
fmulp st(1), st(0)
fld dword ptr [edi + 4]
pop edi
fsub dword ptr [esp + 01Ch]
pop esi
fld dword ptr [ebx + 4]
fsub dword ptr [esp + 018h]
fmulp st(1), st(0)
faddp st(1), st(0)
fld dword ptr [ebp]
pop ebp
fsub dword ptr [esp + 010h]
pop ebx
fld dword ptr [eax]
fsub dword ptr [esp + 0Ch]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fcomp dword ptr ds:[fVehicleLODDistance]
fnstsw ax
test ah, 5
jp short loc_53fa60
mov dl, byte ptr [esp + 8]
test dl, dl
jne short loc_53fa45
mov word ptr [ecx + 010Ch], 0
mov byte ptr [ecx + 0110h], dl
ret 014h
loc_53fa45:
mov ax, word ptr [esp + 4]
cmp ax, word ptr [ecx + 010Ch]
jle short loc_53fa60
mov word ptr [ecx + 010Ch], ax
mov byte ptr [ecx + 0110h], dl
loc_53fa60:
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

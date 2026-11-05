.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN8CCarCtrl26bCarsGeneratedAroundCameraE:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b7ce48:byte
extern unk_b9b970:byte
public _Z37FindPlayerCentreOfWorld_NoSniperShifti
public loc_56e336
public loc_56e33c
public loc_56e35d
public loc_56e361
public loc_56e372
public loc_56e3a1
public loc_56e3c4
public loc_56e3c6
public loc_56e3d3
public loc_56e3d9
public loc_56e3f0
public loc_56e3f6
.text segment byte public use32 'CODE'
_Z37FindPlayerCentreOfWorld_NoSniperShifti:
mov al, byte ptr ds:[_ZN8CCarCtrl26bCarsGeneratedAroundCameraE]
test al, al
je short loc_56e33c
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_56e336
add eax, 030h
ret
loc_56e336:
mov eax, offset unk_b6f02c
ret
loc_56e33c:
mov ecx, dword ptr [esp + 4]
mov edx, ecx
imul edx, edx, 0190h
mov eax, dword ptr [edx + unk_b7ce48]
test eax, eax
je short loc_56e361
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_56e35d
lea eax, [ecx + 030h]
ret
loc_56e35d:
add eax, 4
ret
loc_56e361:
test ecx, ecx
push ebx
mov bl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push edi
mov eax, ecx
jge short loc_56e372
movzx eax, bl
loc_56e372:
imul eax, eax, 0190h
mov eax, dword ptr [eax + _ZN6CWorld7PlayersE]
test eax, eax
je short loc_56e3d9
test dword ptr [eax + 046Ch], 0100h
je short loc_56e3d9
mov edi, dword ptr [eax + 058Ch]
test edi, edi
je short loc_56e3d9
test ecx, ecx
mov eax, ecx
jge short loc_56e3a1
movzx eax, bl
loc_56e3a1:
imul eax, eax, 0190h
mov eax, dword ptr [eax + _ZN6CWorld7PlayersE]
test eax, eax
je short loc_56e3c4
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_56e3c4
mov eax, dword ptr [eax + 058Ch]
jmp short loc_56e3c6
loc_56e3c4:
xor eax, eax
loc_56e3c6:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_56e3d3
pop edi
lea eax, [ecx + 030h]
pop ebx
ret
loc_56e3d3:
pop edi
add eax, 4
pop ebx
ret
loc_56e3d9:
mov edx, dword ptr [edx + _ZN6CWorld7PlayersE]
test edx, edx
je short loc_56e3f6
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_56e3f0
pop edi
add eax, 030h
pop ebx
ret
loc_56e3f0:
pop edi
lea eax, [edx + 4]
pop ebx
ret
loc_56e3f6:
pop edi
mov eax, offset unk_b9b970
pop ebx
ret
db 090h,090h
.text ends
end

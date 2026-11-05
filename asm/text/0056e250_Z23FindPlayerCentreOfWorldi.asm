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
public _Z23FindPlayerCentreOfWorldi
public loc_56e261
public loc_56e27a
public loc_56e291
public loc_56e295
public loc_56e299
public loc_56e2e8
public loc_56e2ea
public loc_56e2f6
public loc_56e2fb
public loc_56e30d
.text segment byte public use32 'CODE'
_Z23FindPlayerCentreOfWorldi:
mov eax, dword ptr [esp + 4]
test eax, eax
mov dl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
jge short loc_56e261
movzx eax, dl
loc_56e261:
mov cl, byte ptr ds:[_ZN8CCarCtrl26bCarsGeneratedAroundCameraE]
test cl, cl
je short loc_56e27a
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
jne short loc_56e291
mov eax, offset unk_b6f02c
ret
loc_56e27a:
imul eax, eax, 0190h
mov ecx, dword ptr [eax + unk_b7ce48]
test ecx, ecx
je short loc_56e299
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_56e295
loc_56e291:
add eax, 030h
ret
loc_56e295:
lea eax, [ecx + 4]
ret
loc_56e299:
movzx ecx, dl
mov edx, ecx
imul edx, edx, 0190h
mov edx, dword ptr [edx + _ZN6CWorld7PlayersE]
test edx, edx
push edi
je short loc_56e2fb
test dword ptr [edx + 046Ch], 0100h
je short loc_56e2fb
mov edi, dword ptr [edx + 058Ch]
test edi, edi
je short loc_56e2fb
imul ecx, ecx, 0190h
mov ecx, dword ptr [ecx + _ZN6CWorld7PlayersE]
test ecx, ecx
je short loc_56e2e8
mov eax, dword ptr [ecx + 046Ch]
test ah, 1
je short loc_56e2e8
mov ecx, dword ptr [ecx + 058Ch]
jmp short loc_56e2ea
loc_56e2e8:
xor ecx, ecx
loc_56e2ea:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_56e2f6
add eax, 030h
pop edi
ret
loc_56e2f6:
lea eax, [ecx + 4]
pop edi
ret
loc_56e2fb:
mov eax, dword ptr [eax + _ZN6CWorld7PlayersE]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_56e30d
lea eax, [ecx + 030h]
pop edi
ret
loc_56e30d:
add eax, 4
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

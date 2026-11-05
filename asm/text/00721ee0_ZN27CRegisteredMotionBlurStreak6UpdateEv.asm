.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN27CRegisteredMotionBlurStreak6UpdateEv
public loc_721f00
public loc_721f3a
public loc_721f3c
public loc_721f60
.text segment byte public use32 'CODE'
_ZN27CRegisteredMotionBlurStreak6UpdateEv:
sub esp, 8
push ebx
push ebp
mov eax, ecx
push esi
mov dword ptr [esp + 010h], eax
xor bl, bl
lea edx, [eax + 052h]
push edi
add eax, 020h
mov dword ptr [esp + 010h], 2
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_721f00:
lea esi, [eax - 0Ch]
mov edi, eax
mov ecx, esi
mov ebp, dword ptr [ecx]
mov dword ptr [edi], ebp
mov ebp, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edi + 4], ebp
mov dword ptr [edi + 8], ecx
lea ecx, [eax + 018h]
mov edi, dword ptr [ecx]
add eax, 024h
test bl, bl
mov dword ptr [eax], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 4], edi
mov dword ptr [eax + 8], ecx
mov al, byte ptr [edx - 1]
mov byte ptr [edx], al
jne short loc_721f3a
test al, al
je short loc_721f3c
loc_721f3a:
mov bl, 1
loc_721f3c:
mov ecx, dword ptr [esp + 010h]
dec edx
dec ecx
mov eax, esi
mov dword ptr [esp + 010h], ecx
jne short loc_721f00
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
test bl, bl
mov byte ptr [eax + 050h], 0
pop ebx
jne short loc_721f60
mov dword ptr [eax], 0
loc_721f60:
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

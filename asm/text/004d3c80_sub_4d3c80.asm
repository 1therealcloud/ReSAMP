.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4d3c80
public loc_4d3c95
public loc_4d3ca3
public loc_4d3cb0
.text segment byte public use32 'CODE'
sub_4d3c80:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [eax + 028h]
mov ecx, dword ptr [esi]
mov al, byte ptr [ecx]
xor edx, edx
test al, al
je short loc_4d3ca3
mov eax, esi
push ebx
loc_4d3c95:
mov ecx, dword ptr [eax + 4]
mov bl, byte ptr [ecx]
add eax, 4
inc edx
test bl, bl
jne short loc_4d3c95
pop ebx
loc_4d3ca3:
mov edx, dword ptr [esi + edx*4]
mov ecx, dword ptr [esp + 0Ch]
pop esi
jmp short loc_4d3cb0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4d3cb0:
mov al, byte ptr [ecx]
inc ecx
mov byte ptr [edx], al
inc edx
test al, al
jne short loc_4d3cb0
ret
db 090h,090h,090h,090h,090h
.text ends
end

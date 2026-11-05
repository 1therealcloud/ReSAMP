.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CCarGenerator__SetLicensePlate
public loc_6f2db7
public loc_6f2dc8
.text segment byte public use32 'CODE'
CCarGenerator__SetLicensePlate:
mov eax, dword ptr [ecx + 0F0h]
cmp eax, 0Fh
je short loc_6f2dc8
mov edx, dword ptr [esp + 4]
shl eax, 4
mov dword ptr [eax + ecx*1], edx
mov eax, dword ptr [ecx + 0F0h]
mov edx, dword ptr [esp + 8]
shl eax, 4
push esi
lea esi, [eax + ecx*1 + 4]
loc_6f2db7:
mov al, byte ptr [edx]
inc edx
mov byte ptr [esi], al
inc esi
test al, al
jne short loc_6f2db7
inc dword ptr [ecx + 0F0h]
pop esi
loc_6f2dc8:
ret 8
db 090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
public _ZN17CEntryExitManager25SetEntryExitFlagWithIndexEijb
public loc_43efa7
public loc_43efae
public loc_43efc0
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager25SetEntryExitFlagWithIndexEijb:
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [edx + eax*1], 0
jns short loc_43efa7
xor eax, eax
jmp short loc_43efae
loc_43efa7:
mov edx, dword ptr [ecx]
imul eax, eax, 03Ch
add eax, edx
loc_43efae:
mov cl, byte ptr [esp + 0Ch]
test cl, cl
je short loc_43efc0
mov cx, word ptr [esp + 8]
or word ptr [eax + 030h], cx
ret
loc_43efc0:
mov edx, dword ptr [esp + 8]
not edx
and word ptr [eax + 030h], dx
ret
db 090h,090h,090h,090h,090h
.text ends
end

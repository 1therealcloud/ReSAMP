.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_453000
public loc_453035
public loc_453054
public loc_45305b
public loc_45305c
.text segment byte public use32 'CODE'
_sub_453000:
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax], 0
jne short loc_45305c
mov cx, word ptr [eax + 4]
push esi
mov si, word ptr [esp + 0Ch]
cmp si, cx
jge short loc_45305b
cmp cx, 07FFFh
je short loc_453035
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je short loc_453035
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 0Ch], edx
loc_453035:
mov edx, dword ptr [esp + 010h]
movsx ecx, si
shl ecx, 4
add ecx, edx
mov edx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], edx
mov dword ptr [eax + 0Ch], ecx
mov edx, dword ptr [ecx + 8]
test edx, edx
je short loc_453054
mov dword ptr [edx + 0Ch], eax
loc_453054:
mov dword ptr [ecx + 8], eax
mov word ptr [eax + 4], si
loc_45305b:
pop esi
loc_45305c:
ret
db 090h,090h,090h
.text ends
end

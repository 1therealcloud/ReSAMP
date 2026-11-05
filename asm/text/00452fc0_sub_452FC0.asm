.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_452FC0
public loc_452fea
.text segment byte public use32 'CODE'
_sub_452FC0:
mov ecx, dword ptr [esp + 0Ch]
push esi
mov si, word ptr [esp + 0Ch]
movsx eax, si
shl eax, 4
mov edx, dword ptr [ecx + eax*1 + 8]
add ecx, eax
mov eax, dword ptr [esp + 8]
mov dword ptr [eax + 8], edx
mov dword ptr [eax + 0Ch], ecx
mov edx, dword ptr [ecx + 8]
test edx, edx
je short loc_452fea
mov dword ptr [edx + 0Ch], eax
loc_452fea:
mov dword ptr [ecx + 8], eax
mov word ptr [eax + 4], si
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CHud9m_MessageE:byte
public _ZN4CHud10SetMessageEPc
public loc_588f70
public loc_588f93
public loc_588fa5
.text segment byte public use32 'CODE'
_ZN4CHud10SetMessageEPc:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
xor ebx, ebx
xor eax, eax
cmp esi, ebx
je short loc_588f93
mov edi, edi
loc_588f70:
movzx ecx, ax
mov dl, byte ptr [ecx + esi*1]
db 03Ah,0D3h ; cmp dl, bl
je short loc_588fa5
inc eax
cmp ax, 0190h
mov byte ptr [ecx + _ZN4CHud9m_MessageE], dl
jb short loc_588f70
movzx eax, ax
pop esi
mov byte ptr [eax + _ZN4CHud9m_MessageE], bl
pop ebx
ret
loc_588f93:
movzx ecx, ax
mov byte ptr ds:[_ZN4CHud9m_MessageE], bl
pop esi
mov byte ptr [ecx + _ZN4CHud9m_MessageE], bl
pop ebx
ret
loc_588fa5:
movzx edx, ax
pop esi
mov byte ptr [edx + _ZN4CHud9m_MessageE], bl
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

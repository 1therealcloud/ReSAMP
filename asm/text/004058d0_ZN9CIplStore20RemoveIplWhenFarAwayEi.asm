.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CIplStore8ms_pPoolE:byte
public _ZN9CIplStore20RemoveIplWhenFarAwayEi
public loc_4058ed
.text segment byte public use32 'CODE'
_ZN9CIplStore20RemoveIplWhenFarAwayEi:
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [edx + eax*1], 0
jns short loc_4058ed
xor eax, eax
mov byte ptr [eax + 02Fh], al
mov byte ptr [eax + 030h], 1
ret
loc_4058ed:
mov edx, dword ptr [ecx]
imul eax, eax, 034h
add eax, edx
mov byte ptr [eax + 02Fh], 0
mov byte ptr [eax + 030h], 1
ret
db 090h,090h,090h
.text ends
end

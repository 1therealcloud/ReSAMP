.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z13GxtCharOvrStrPcS_i
public loc_7186c6
public loc_7186d0
public loc_7186db
.text segment byte public use32 'CODE'
_Z13GxtCharOvrStrPcS_i:
mov edx, dword ptr [esp + 0Ch]
test edx, edx
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
mov ecx, eax
jle short loc_7186c6
lea ecx, [eax + edx*1]
loc_7186c6:
mov dl, byte ptr [esi]
test dl, dl
je short loc_7186db
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_7186d0:
mov byte ptr [ecx], dl
mov dl, byte ptr [esi + 1]
inc ecx
inc esi
test dl, dl
jne short loc_7186d0
loc_7186db:
mov byte ptr [ecx], 0
pop esi
ret
.text ends
end

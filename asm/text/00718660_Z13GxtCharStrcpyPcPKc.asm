.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z13GxtCharStrcpyPcPKc
public loc_718673
public loc_71867e
.text segment byte public use32 'CODE'
_Z13GxtCharStrcpyPcPKc:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
mov dl, byte ptr [esi]
test dl, dl
mov ecx, eax
je short loc_71867e
sub esi, eax
loc_718673:
mov byte ptr [ecx], dl
mov dl, byte ptr [esi + ecx*1 + 1]
inc ecx
test dl, dl
jne short loc_718673
loc_71867e:
mov byte ptr [ecx], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

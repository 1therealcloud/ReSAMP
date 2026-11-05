.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z13GxtCharStrcatPcS_
public loc_718640
public loc_718648
public loc_718650
public loc_71865b
.text segment byte public use32 'CODE'
_Z13GxtCharStrcatPcS_:
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax], 0
push esi
mov esi, dword ptr [esp + 0Ch]
mov ecx, eax
je short loc_718648
loc_718640:
mov dl, byte ptr [ecx + 1]
inc ecx
test dl, dl
jne short loc_718640
loc_718648:
mov dl, byte ptr [esi]
test dl, dl
je short loc_71865b
mov edi, edi
loc_718650:
mov byte ptr [ecx], dl
mov dl, byte ptr [esi + 1]
inc ecx
inc esi
test dl, dl
jne short loc_718650
loc_71865b:
mov byte ptr [ecx], 0
pop esi
ret
.text ends
end

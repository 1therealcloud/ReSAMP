.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_780bab:near
public ??_GCWin32Heap@ATL@@UAEPAXI@Z_8
public loc_780f24
.text segment byte public use32 'CODE'
??_GCWin32Heap@ATL@@UAEPAXI@Z_8:
push esi
mov esi, ecx
call near ptr sub_780bab
test byte ptr [esp + 8], 1
je short loc_780f24
push esi
call near ptr _ZdlPv
pop ecx
loc_780f24:
mov eax, esi
pop esi
ret 4
.text ends
end

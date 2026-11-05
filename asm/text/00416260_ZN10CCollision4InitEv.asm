.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColStore10InitialiseEv:near
extern _Znaj:near
extern _freeColLinks:byte
extern colLinksSpool:byte
extern freeCollinksList:byte
extern unk_9655d4:byte
extern unk_96592c:byte
extern unk_965938:byte
extern unk_96593c:byte
extern unk_96594c:byte
extern unk_965950:byte
extern unk_965954:byte
public _ZN10CCollision4InitEv
public loc_4162a0
.text segment byte public use32 'CODE'
_ZN10CCollision4InitEv:
push 0258h
call near ptr _Znaj
mov edx, offset unk_965950
add esp, 4
mov dword ptr ds:[colLinksSpool], eax
mov dword ptr ds:[freeCollinksList], offset unk_965938
mov dword ptr ds:[unk_96593c], offset unk_96592c
mov dword ptr ds:[unk_96594c], edx
mov dword ptr ds:[unk_965954], offset _freeColLinks
mov ecx, 0258h
loc_4162a0:
mov eax, dword ptr ds:[colLinksSpool]
sub ecx, 0Ch
lea eax, [ecx + eax*1]
mov dword ptr [eax + 8], edx
mov edx, dword ptr ds:[unk_96594c]
mov dword ptr [edx + 4], eax
mov edx, eax
mov dword ptr [eax + 4], offset _freeColLinks
mov dword ptr ds:[unk_96594c], edx
jne short loc_4162a0
mov dword ptr ds:[unk_9655d4], 0
jmp near ptr _ZN9CColStore10InitialiseEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

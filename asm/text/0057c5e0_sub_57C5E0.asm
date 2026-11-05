.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RenderFontBuffer:near
extern _MessageLoop:near
extern _Z14RsEventHandler7RsEventPv:near
extern _Z19DoRWStuffEndOfFrameb:near
extern _Z21DoRWStuffStartOfFramesssssss:near
extern _ZN12CMenuManager13MessageScreenEPcbb:near
extern _ZN4CPad10UpdatePadsEv:near
extern _ZN4CPad6GetPadEi:near
extern msg:byte
extern unk_b73138:byte
extern unk_b733a8:byte
extern unk_c17050:byte
public _sub_57C5E0
public loc_57c654
.text segment byte public use32 'CODE'
_sub_57C5E0:
push esi
push 0
push 0
push 0
push 0
push 0
push 0
push 0
mov esi, ecx
call near ptr _Z21DoRWStuffStartOfFramesssssss
mov eax, dword ptr ds:[unk_c17050]
add esp, 01Ch
test eax, eax
jne short loc_57c654
call near ptr _MessageLoop
call near ptr _ZN4CPad10UpdatePadsEv
push 0
push 1
push offset msg
mov ecx, esi
call near ptr _ZN12CMenuManager13MessageScreenEPcbb
call near ptr RenderFontBuffer
call near ptr _Z19DoRWStuffEndOfFrameb
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733a8], 0
je short loc_57c654
cmp word ptr ds:[unk_b73138], 0
jne short loc_57c654
push 0
push 01Eh
mov byte ptr [esi + 058h], 1
call near ptr _Z14RsEventHandler7RsEventPv
add esp, 8
loc_57c654:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

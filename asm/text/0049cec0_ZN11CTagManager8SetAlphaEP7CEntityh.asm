.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager10ms_numTagsE:byte
extern _ZN11CTagManager10ms_tagDescE:byte
extern _ZN11CTagManager12ms_numTaggedE:byte
extern _ZN18CVisibilityPlugins12SetUserValueEP8RpAtomict:near
extern _ZN8CGarages14TriggerMessageEPcsts:near
extern aTag_all:byte
extern aTag_one:byte
extern unk_a9a8b8:byte
extern unk_a9a8bc:byte
extern unk_b6f065:byte
public _ZN11CTagManager8SetAlphaEP7CEntityh
public loc_49cee6
public loc_49cef2
public loc_49cf02
public loc_49cf04
public loc_49cf14
public loc_49cf25
public loc_49cf32
public loc_49cf3c
public loc_49cf6c
public loc_49cf75
public loc_49cf89
.text segment byte public use32 'CODE'
_ZN11CTagManager8SetAlphaEP7CEntityh:
push ecx
push ebx
mov bl, byte ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 018h]
test eax, eax
push edi
mov byte ptr [esp + 0Fh], 0
je short loc_49cee6
movzx cx, bl
push ecx
push eax
call near ptr _ZN18CVisibilityPlugins12SetUserValueEP8RpAtomict
add esp, 8
loc_49cee6:
mov edi, dword ptr ds:[_ZN11CTagManager10ms_numTagsE]
mov eax, edi
test eax, eax
je short loc_49cf02
loc_49cef2:
mov ecx, dword ptr [eax*8 + unk_a9a8b8]
dec eax
cmp ecx, esi
je short loc_49cf6c
test eax, eax
jne short loc_49cef2
loc_49cf02:
xor eax, eax
loc_49cf04:
mov dl, 0E4h
db 03Ah,0DAh ; cmp bl, dl
jbe short loc_49cf14
cmp byte ptr [eax + 4], dl
ja short loc_49cf14
mov byte ptr [esp + 0Fh], 1
loc_49cf14:
mov byte ptr [eax + 4], bl
xor ecx, ecx
mov eax, edi
test eax, eax
mov dword ptr ds:[_ZN11CTagManager12ms_numTaggedE], ecx
je short loc_49cf3c
loc_49cf25:
mov bl, byte ptr [eax*8 + unk_a9a8bc]
dec eax
db 03Ah,0DAh ; cmp bl, dl
jbe short loc_49cf32
inc ecx
loc_49cf32:
test eax, eax
jne short loc_49cf25
mov dword ptr ds:[_ZN11CTagManager12ms_numTaggedE], ecx
loc_49cf3c:
mov al, byte ptr [esp + 0Fh]
test al, al
je short loc_49cf89
mov al, byte ptr ds:[unk_b6f065]
test al, al
jne short loc_49cf89
cmp ecx, edi
jne short loc_49cf75
push -1
push 01388h
push -1
push offset aTag_all
call near ptr _ZN8CGarages14TriggerMessageEPcsts
add esp, 010h
pop edi
pop esi
pop ebx
pop ecx
ret
loc_49cf6c:
lea eax, [eax*8 + _ZN11CTagManager10ms_tagDescE]
jmp short loc_49cf04
loc_49cf75:
push edi
push 01388h
push ecx
push offset aTag_one
call near ptr _ZN8CGarages14TriggerMessageEPcsts
add esp, 010h
loc_49cf89:
pop edi
pop esi
pop ebx
pop ecx
ret
db 090h,090h
.text ends
end

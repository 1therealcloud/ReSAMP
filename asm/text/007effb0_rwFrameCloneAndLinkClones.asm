.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _rwFrameCloneRecurse:near
public __rwFrameCloneAndLinkClones
public loc_7f0033
public loc_7f0048
.text segment byte public use32 'CODE'
__rwFrameCloneAndLinkClones:
mov eax, dword ptr [esp + 4]
push 0
push eax
call near ptr _rwFrameCloneRecurse
add esp, 8
test eax, eax
je near ptr loc_7f0048
mov cl, byte ptr [eax + 3]
mov edx, dword ptr [eax + 0A0h]
and cl, 0FCh
mov byte ptr [eax + 3], cl
xor ecx, ecx
mov cl, byte ptr [edx + 3]
test cl, 3
jne short loc_7f0033
push esi
mov esi, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr [esi + 0BCh]
mov dword ptr [edx + 8], esi
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr [eax + 0A0h]
add edx, 0BCh
mov dword ptr [esi + 0Ch], edx
mov esi, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [eax + 0A0h]
mov esi, dword ptr [esi + 0BCh]
add edx, 8
mov dword ptr [esi + 4], edx
mov edx, dword ptr [eax + 0A0h]
mov esi, dword ptr ds:[_RwEngineInstance]
add edx, 8
mov dword ptr [esi + 0BCh], edx
pop esi
loc_7f0033:
mov edx, dword ptr [eax + 0A0h]
or cl, 3
mov byte ptr [edx + 3], cl
mov cl, byte ptr [eax + 3]
or cl, 0Ch
mov byte ptr [eax + 3], cl
loc_7f0048:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

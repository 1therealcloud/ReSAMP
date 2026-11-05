.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _Z18RwFrameSetIdentityP7RwFrame
public loc_7f114e
.text segment byte public use32 'CODE'
_Z18RwFrameSetIdentityP7RwFrame:
mov eax, dword ptr [esp + 4]
mov ecx, 03F800000h
mov dword ptr [eax + 038h], ecx
mov dword ptr [eax + 024h], ecx
mov dword ptr [eax + 010h], ecx
mov edx, dword ptr [eax + 0A0h]
xor ecx, ecx
mov dword ptr [eax + 020h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 034h], ecx
mov dword ptr [eax + 030h], ecx
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 048h], ecx
mov dword ptr [eax + 044h], ecx
mov dword ptr [eax + 040h], ecx
mov ecx, dword ptr [eax + 01Ch]
or ecx, 020003h
mov dword ptr [eax + 01Ch], ecx
xor ecx, ecx
mov cl, byte ptr [edx + 3]
test cl, 3
jne short loc_7f114e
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
loc_7f114e:
mov edx, dword ptr [eax + 0A0h]
or cl, 3
mov byte ptr [edx + 3], cl
mov cl, byte ptr [eax + 3]
or cl, 0Ch
mov byte ptr [eax + 3], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

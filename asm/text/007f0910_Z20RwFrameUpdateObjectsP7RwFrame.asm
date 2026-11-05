.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _Z20RwFrameUpdateObjectsP7RwFrame
public loc_7f0977
.text segment byte public use32 'CODE'
_Z20RwFrameUpdateObjectsP7RwFrame:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
mov edx, dword ptr [eax + 0A0h]
mov cl, byte ptr [edx + 3]
test cl, 3
jne short loc_7f0977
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
loc_7f0977:
mov edx, dword ptr [eax + 0A0h]
or cl, 3
mov byte ptr [edx + 3], cl
mov cl, byte ptr [eax + 3]
or cl, 0Ch
mov byte ptr [eax + 3], cl
ret
db 090h,090h,090h
.text ends
end

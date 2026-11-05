.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c980d8:byte
public _Z19RwRasterPushContextP8RwRaster
public loc_7fb0a6
.text segment byte public use32 'CODE'
_Z19RwRasterPushContextP8RwRaster:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 8]
push 0
push esi
push 0
call dword ptr [eax + 074h]
add esp, 0Ch
test eax, eax
je short loc_7fb0a6
mov eax, dword ptr ds:[unk_c980d8]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [eax + ecx*1 + 028h]
inc edx
mov dword ptr [eax + ecx*1 + 028h], edx
mov eax, dword ptr ds:[unk_c980d8]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [eax + ecx*1 + 028h]
lea eax, [eax + edx*4]
mov dword ptr [eax + ecx*1], esi
mov eax, esi
pop esi
ret
loc_7fb0a6:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end

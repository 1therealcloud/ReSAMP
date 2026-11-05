.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN13CBrightLights13aBrightLightsE:byte
extern _ZN18CMotionBlurStreaks8aStreaksE:byte
extern _ZN27CRegisteredMotionBlurStreak6RenderEv:near
extern unk_b7c4ca:byte
extern unk_b7c4cc:byte
extern unk_b7c4ce:byte
public _ZN18CMotionBlurStreaks6RenderEv
public loc_7240f0
public loc_724181
public loc_724188
public loc_7241ba
.text segment byte public use32 'CODE'
_ZN18CMotionBlurStreaks6RenderEv:
push ebx
push esi
xor bl, bl
mov esi, offset _ZN18CMotionBlurStreaks8aStreaksE
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_7240f0:
cmp dword ptr [esi], 0
je near ptr loc_724188
test bl, bl
jne near ptr loc_724181
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Eh
call dword ptr [edx + 020h]
movzx eax, word ptr ds:[unk_b7c4ca]
movzx ecx, word ptr ds:[unk_b7c4cc]
movzx edx, word ptr ds:[unk_b7c4ce]
or eax, 0FFFFFF00h
shl eax, 8
or eax, ecx
shl eax, 8
or eax, edx
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push 0Fh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [eax + 020h]
add esp, 038h
mov bl, 1
loc_724181:
mov ecx, esi
call near ptr _ZN27CRegisteredMotionBlurStreak6RenderEv
loc_724188:
add esi, 054h
cmp esi, offset _ZN13CBrightLights13aBrightLightsE
jl near ptr loc_7240f0
pop esi
test bl, bl
pop ebx
je short loc_7241ba
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [edx + 020h]
add esp, 010h
loc_7241ba:
ret
db 090h,090h,090h,090h,090h
.text ends
end

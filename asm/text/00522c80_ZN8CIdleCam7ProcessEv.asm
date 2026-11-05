.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CIdleCam15SetTargetPlayerEv:near
extern _ZN8CIdleCam20ProcessIdleCamTickerEv:near
extern _ZN8CIdleCam3RunEv:near
extern _ZN8CIdleCam5ResetEb:near
extern gbCineyCamProcessedOnFrame:byte
extern unk_858c54:byte
extern unk_b6f081:byte
extern unk_b6f19c:byte
extern unk_c0b184:byte
public _ZN8CIdleCam7ProcessEv
public loc_522cb2
public loc_522d12
public loc_522d30
.text segment byte public use32 'CODE'
_ZN8CIdleCam7ProcessEv:
push ecx
push esi
mov esi, ecx
call near ptr _ZN8CIdleCam20ProcessIdleCamTickerEv
fild dword ptr [esi + 094h]
fcomp dword ptr [esi + 028h]
fnstsw ax
test ah, 041h
jne near ptr loc_522d30
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test eax, eax
jge short loc_522cb2
fadd dword ptr ds:[unk_858c54]
loc_522cb2:
movzx ecx, byte ptr ds:[unk_b6f081]
fstp dword ptr [esp + 4]
mov eax, dword ptr [esi + 030h]
imul ecx, ecx, 0238h
add ecx, offset unk_b6f19c
mov dword ptr [esi + 098h], ecx
mov edx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
dec edx
cmp eax, edx
jae short loc_522d12
mov dl, byte ptr ds:[unk_c0b184]
or dl, 1
push 0
mov ecx, esi
mov byte ptr ds:[unk_c0b184], dl
call near ptr _ZN8CIdleCam5ResetEb
mov eax, dword ptr [esp + 4]
push -1
mov dword ptr [esi + 02Ch], eax
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
mov ecx, esi
call near ptr _ZN8CIdleCam15SetTargetPlayerEv
mov byte ptr [esi + 078h], 1
loc_522d12:
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
mov dword ptr [esi + 030h], ecx
mov ecx, esi
call near ptr _ZN8CIdleCam3RunEv
mov edx, dword ptr [esi + 030h]
mov dword ptr ds:[gbCineyCamProcessedOnFrame], edx
mov al, 1
pop esi
pop ecx
ret
loc_522d30:
xor al, al
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

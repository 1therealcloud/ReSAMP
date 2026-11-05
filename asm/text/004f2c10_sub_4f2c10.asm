.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
public sub_4f2c10
public loc_4f2c4d
public loc_4f2c67
public loc_4f2c8f
.text segment byte public use32 'CODE'
sub_4f2c10:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0A0h]
test ecx, ecx
je short loc_4f2c8f
mov eax, dword ptr [esi + 0A4h]
test eax, eax
je short loc_4f2c8f
mov dl, byte ptr [esi + 098h]
test dl, dl
je short loc_4f2c4d
fld dword ptr [ecx + 014h]
fstp dword ptr [eax + 014h]
mov eax, dword ptr [esi + 0A0h]
mov dword ptr [eax + 014h], 0C2C80000h
mov byte ptr [esi + 098h], 0
jmp short loc_4f2c67
loc_4f2c4d:
fld dword ptr [eax + 014h]
fstp dword ptr [ecx + 014h]
mov ecx, dword ptr [esi + 0A4h]
mov dword ptr [ecx + 014h], 0C2C80000h
mov byte ptr [esi + 098h], 1
loc_4f2c67:
movzx edx, word ptr [esi + 090h]
movzx eax, word ptr [esi + 08Eh]
push edi
mov edi, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
push edx
push eax
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
add eax, edi
mov dword ptr [esi + 094h], eax
pop edi
loc_4f2c8f:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CHud12m_BigMessageE:byte
extern _ZN9CMessages17ClearThisBigPrintEPc:near
extern unk_baa3dc:byte
extern unk_c1a970:byte
public _ZN9CMessages20ClearThisBigPrintNowEj
public loc_69ed9e
.text segment byte public use32 'CODE'
_ZN9CMessages20ClearThisBigPrintNowEj:
push esi
mov esi, dword ptr [esp + 8]
lea eax, [esi + esi*2]
shl eax, 6
mov eax, dword ptr [eax + unk_c1a970]
test eax, eax
je short loc_69ed9e
push eax
call near ptr _ZN9CMessages17ClearThisBigPrintEPc
add esp, 4
loc_69ed9e:
mov ecx, esi
shl ecx, 7
mov dword ptr [esi*4 + unk_baa3dc], 0
mov byte ptr [ecx + _ZN4CHud12m_BigMessageE], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

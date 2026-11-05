.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ArePopulationCheatsUsed:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
public sub_610720
public loc_61075d
public loc_610761
.text segment byte public use32 'CODE'
sub_610720:
push esi
mov esi, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
test esi, esi
je short loc_61075d
call near ptr ArePopulationCheatsUsed
test al, al
jne short loc_610761
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movzx eax, byte ptr [ecx + 03Ah]
test eax, eax
je short loc_610761
lea ecx, [eax - 1]
xor eax, eax
mov al, byte ptr [esi + 010h]
mov edx, 1
shl edx, cl
and eax, 0Fh
db 084h,0D0h ; test al, dl
jne short loc_610761
loc_61075d:
xor al, al
pop esi
ret
loc_610761:
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

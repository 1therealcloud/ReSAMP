.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CTimeCycle16m_bExtraColourOnE:byte
extern _ZN10CTimeCycle18m_ExtraColourInterE:byte
extern _ZN10CTimeCycle19CalcColoursForPointE7CVectorP10CColourSet:near
public _ZN10CTimeCycle19FindFarClipForCoorsE7CVector
.text segment byte public use32 'CODE'
_ZN10CTimeCycle19FindFarClipForCoorsE7CVector:
sub esp, 0B0h
mov eax, dword ptr ds:[_ZN10CTimeCycle18m_ExtraColourInterE]
push ebx
mov ebx, dword ptr ds:[_ZN10CTimeCycle16m_bExtraColourOnE]
lea ecx, [esp + 8]
push ecx
mov ecx, dword ptr [esp + 0C0h]
test ebx, ebx
setne bl
mov dword ptr [esp + 8], eax
mov eax, dword ptr [esp + 0BCh]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 0D0h]
mov dword ptr [edx + 4], ecx
mov dword ptr ds:[_ZN10CTimeCycle16m_bExtraColourOnE], 0
mov dword ptr ds:[_ZN10CTimeCycle18m_ExtraColourInterE], 0
mov dword ptr [edx + 8], eax
call near ptr _ZN10CTimeCycle19CalcColoursForPointE7CVectorP10CColourSet
fld dword ptr [esp + 068h]
mov edx, dword ptr [esp + 014h]
movzx ecx, bl
add esp, 010h
mov dword ptr ds:[_ZN10CTimeCycle16m_bExtraColourOnE], ecx
mov dword ptr ds:[_ZN10CTimeCycle18m_ExtraColourInterE], edx
pop ebx
add esp, 0B0h
ret
db 090h,090h,090h
.text ends
end

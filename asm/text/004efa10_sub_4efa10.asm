.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CAEAudioEnvironment22GetDistanceAttenuationEf:near
extern _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_:near
extern sub_4d7f60:near
public sub_4efa10
public loc_4efa30
.text segment byte public use32 'CODE'
sub_4efa10:
sub esp, 010h
push esi
mov esi, ecx
test byte ptr [esi + 056h], 1
je short loc_4efa30
fld dword ptr [esi + 014h]
fstp dword ptr [esi + 060h]
fld dword ptr [esi + 06Ch]
fsubr dword ptr [esi + 060h]
fstp dword ptr [esi + 060h]
pop esi
add esp, 010h
ret
loc_4efa30:
lea eax, [esi + 024h]
push eax
lea ecx, [esp + 0Ch]
push ecx
call near ptr _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fsqrt
fdiv dword ptr [esi + 018h]
fstp dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0Ch]
push edx
call near ptr _ZN19CAEAudioEnvironment22GetDistanceAttenuationEf
fstp dword ptr [esp + 010h]
lea eax, [esp + 014h]
push eax
call near ptr sub_4d7f60
fadd dword ptr [esp + 014h]
add esp, 010h
fadd dword ptr [esi + 014h]
fstp dword ptr [esi + 060h]
fld dword ptr [esi + 06Ch]
fsubr dword ptr [esi + 060h]
fstp dword ptr [esi + 060h]
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

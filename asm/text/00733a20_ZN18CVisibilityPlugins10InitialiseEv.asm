.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins11m_alphaListE:byte
extern _ZN18CVisibilityPlugins17m_alphaEntityListE:byte
extern _ZN18CVisibilityPlugins18ms_weaponPedsForPCE:byte
extern _ZN18CVisibilityPlugins21m_alphaBoatAtomicListE:byte
extern _ZN18CVisibilityPlugins25m_alphaReallyDrawLastListE:byte
extern _ZN18CVisibilityPlugins27m_alphaUnderwaterEntityListE:byte
extern _Znaj:near
extern unk_c88078:byte
extern unk_c88080:byte
extern unk_c88084:byte
extern unk_c8808c:byte
extern unk_c88090:byte
extern unk_c88098:byte
extern unk_c880a8:byte
extern unk_c880ac:byte
extern unk_c880b8:byte
extern unk_c880c0:byte
extern unk_c880d0:byte
extern unk_c880d8:byte
extern unk_c880dc:byte
extern unk_c880e4:byte
extern unk_c880e8:byte
extern unk_c880f0:byte
extern unk_c88100:byte
extern unk_c88104:byte
extern unk_c88110:byte
extern unk_c88118:byte
extern unk_c88128:byte
extern unk_c88130:byte
extern unk_c88134:byte
extern unk_c8813c:byte
extern unk_c88140:byte
extern unk_c88148:byte
extern unk_c88158:byte
extern unk_c8815c:byte
extern unk_c88168:byte
extern unk_c88170:byte
extern unk_c88180:byte
extern unk_c88188:byte
extern unk_c8818c:byte
extern unk_c88194:byte
extern unk_c88198:byte
extern unk_c881a0:byte
extern unk_c881b0:byte
extern unk_c881b4:byte
extern unk_c881c0:byte
extern unk_c881c8:byte
extern unk_c881d8:byte
extern unk_c881e0:byte
extern unk_c881e4:byte
extern unk_c881ec:byte
extern unk_c881f0:byte
extern unk_c881f8:byte
extern unk_c88208:byte
extern unk_c8820c:byte
extern unk_c88218:byte
extern unk_c88220:byte
extern unk_c8822c:byte
extern unk_c88230:byte
extern unk_c88234:byte
extern unk_c8823c:byte
extern unk_c88244:byte
extern unk_c88248:byte
extern unk_c8824c:byte
extern unk_c88254:byte
public _ZN18CVisibilityPlugins10InitialiseEv
public loc_733a62
public loc_733ae0
public loc_733b60
public loc_733be0
public loc_733c60
public loc_733ce0
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins10InitialiseEv:
push esi
push 0190h
call near ptr _Znaj
mov edx, offset unk_c880ac
mov esi, offset unk_c88098
add esp, 4
mov dword ptr ds:[unk_c880c0], eax
mov dword ptr ds:[unk_c88080], offset unk_c88084
mov dword ptr ds:[unk_c88090], offset _ZN18CVisibilityPlugins11m_alphaListE
mov dword ptr ds:[unk_c880a8], edx
mov dword ptr ds:[unk_c880b8], esi
mov ecx, 0190h
loc_733a62:
mov eax, dword ptr ds:[unk_c880c0]
sub ecx, 014h
lea eax, [ecx + eax*1]
mov dword ptr [eax + 010h], edx
mov edx, dword ptr ds:[unk_c880a8]
mov dword ptr [edx + 0Ch], eax
mov edx, eax
mov dword ptr [eax + 0Ch], esi
mov dword ptr ds:[unk_c880a8], edx
jne short loc_733a62
push 0190h
mov dword ptr ds:[unk_c88078], 0
mov dword ptr ds:[unk_c8808c], 04CBEBC20h
call near ptr _Znaj
mov edx, offset unk_c88104
mov esi, offset unk_c880f0
add esp, 4
mov dword ptr ds:[unk_c88118], eax
mov dword ptr ds:[unk_c880d8], offset unk_c880dc
mov dword ptr ds:[unk_c880e8], offset _ZN18CVisibilityPlugins21m_alphaBoatAtomicListE
mov dword ptr ds:[unk_c88100], edx
mov dword ptr ds:[unk_c88110], esi
mov ecx, 0190h
jmp short loc_733ae0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_733ae0:
mov eax, dword ptr ds:[unk_c88118]
sub ecx, 014h
lea eax, [ecx + eax*1]
mov dword ptr [eax + 010h], edx
mov edx, dword ptr ds:[unk_c88100]
mov dword ptr [edx + 0Ch], eax
mov edx, eax
mov dword ptr [eax + 0Ch], esi
mov dword ptr ds:[unk_c88100], edx
jne short loc_733ae0
push 0FA0h
mov dword ptr ds:[unk_c880d0], 0
mov dword ptr ds:[unk_c880e4], 04CBEBC20h
call near ptr _Znaj
mov edx, offset unk_c8815c
mov esi, offset unk_c88148
add esp, 4
mov dword ptr ds:[unk_c88170], eax
mov dword ptr ds:[unk_c88130], offset unk_c88134
mov dword ptr ds:[unk_c88140], offset _ZN18CVisibilityPlugins17m_alphaEntityListE
mov dword ptr ds:[unk_c88158], edx
mov dword ptr ds:[unk_c88168], esi
mov ecx, 0FA0h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_733b60:
mov eax, dword ptr ds:[unk_c88170]
sub ecx, 014h
lea eax, [ecx + eax*1]
mov dword ptr [eax + 010h], edx
mov edx, dword ptr ds:[unk_c88158]
mov dword ptr [edx + 0Ch], eax
mov edx, eax
mov dword ptr [eax + 0Ch], esi
mov dword ptr ds:[unk_c88158], edx
jne short loc_733b60
push 07D0h
mov dword ptr ds:[unk_c88128], 0
mov dword ptr ds:[unk_c8813c], 04CBEBC20h
call near ptr _Znaj
mov edx, offset unk_c881b4
mov esi, offset unk_c881a0
add esp, 4
mov dword ptr ds:[unk_c881c8], eax
mov dword ptr ds:[unk_c88188], offset unk_c8818c
mov dword ptr ds:[unk_c88198], offset _ZN18CVisibilityPlugins27m_alphaUnderwaterEntityListE
mov dword ptr ds:[unk_c881b0], edx
mov dword ptr ds:[unk_c881c0], esi
mov ecx, 07D0h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_733be0:
mov eax, dword ptr ds:[unk_c881c8]
sub ecx, 014h
lea eax, [ecx + eax*1]
mov dword ptr [eax + 010h], edx
mov edx, dword ptr ds:[unk_c881b0]
mov dword ptr [edx + 0Ch], eax
mov edx, eax
mov dword ptr [eax + 0Ch], esi
mov dword ptr ds:[unk_c881b0], edx
jne short loc_733be0
push 03E8h
mov dword ptr ds:[unk_c88180], 0
mov dword ptr ds:[unk_c88194], 04CBEBC20h
call near ptr _Znaj
mov edx, offset unk_c8820c
mov esi, offset unk_c881f8
add esp, 4
mov dword ptr ds:[unk_c88220], eax
mov dword ptr ds:[unk_c881e0], offset unk_c881e4
mov dword ptr ds:[unk_c881f0], offset _ZN18CVisibilityPlugins25m_alphaReallyDrawLastListE
mov dword ptr ds:[unk_c88208], edx
mov dword ptr ds:[unk_c88218], esi
mov ecx, 03E8h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_733c60:
mov eax, dword ptr ds:[unk_c88220]
sub ecx, 014h
lea eax, [ecx + eax*1]
mov dword ptr [eax + 010h], edx
mov edx, dword ptr ds:[unk_c88208]
mov dword ptr [edx + 0Ch], eax
mov edx, eax
mov dword ptr [eax + 0Ch], esi
mov dword ptr ds:[unk_c88208], edx
jne short loc_733c60
push 04B0h
mov dword ptr ds:[unk_c881d8], 0
mov dword ptr ds:[unk_c881ec], 04CBEBC20h
call near ptr _Znaj
mov edx, offset unk_c88248
mov esi, offset unk_c8823c
add esp, 4
mov dword ptr ds:[unk_c88254], eax
mov dword ptr ds:[unk_c8822c], offset unk_c88230
mov dword ptr ds:[unk_c88234], offset _ZN18CVisibilityPlugins18ms_weaponPedsForPCE
mov dword ptr ds:[unk_c88244], edx
mov dword ptr ds:[unk_c8824c], esi
mov ecx, 04B0h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_733ce0:
mov eax, dword ptr ds:[unk_c88254]
sub ecx, 0Ch
lea eax, [ecx + eax*1]
mov dword ptr [eax + 8], edx
mov edx, dword ptr ds:[unk_c88244]
mov dword ptr [edx + 4], eax
mov edx, eax
mov dword ptr [eax + 4], esi
mov dword ptr ds:[unk_c88244], edx
jne short loc_733ce0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CPedScriptedTaskRecord16ms_scriptedTasksE:byte
extern _ZN9CPedStats13ms_apPedStatsE:byte
extern unk_c0b1ec:byte
public sub_608580
public loc_608590
public loc_6085a2
.text segment byte public use32 'CODE'
sub_608580:
push esi
mov esi, dword ptr [esp + 8]
xor eax, eax
xor edx, edx
mov ecx, offset unk_c0b1ec
mov edi, edi
loc_608590:
cmp dword ptr [ecx], esi
je short loc_6085a2
add ecx, 014h
inc edx
cmp ecx, offset _ZN9CPedStats13ms_apPedStatsE
jl short loc_608590
pop esi
ret
loc_6085a2:
lea eax, [edx + edx*4]
lea eax, [eax*4 + _ZN22CPedScriptedTaskRecord16ms_scriptedTasksE]
pop esi
ret
db 090h,090h
.text ends
end

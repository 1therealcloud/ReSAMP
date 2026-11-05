.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CPedIntelligence20RecordEventForScriptEii
public loc_60206e
public loc_60207a
.text segment byte public use32 'CODE'
_ZN16CPedIntelligence20RecordEventForScriptEii:
mov eax, dword ptr [esp + 4]
cmp eax, 020h
je short loc_60207a
test eax, eax
mov edx, dword ptr [esp + 8]
je short loc_60206e
push esi
movzx esi, byte ptr [ecx + 0D2h]
cmp edx, esi
pop esi
jle short loc_60207a
loc_60206e:
mov byte ptr [ecx + 0D1h], al
mov byte ptr [ecx + 0D2h], dl
loc_60207a:
ret 8
db 090h,090h,090h
.text ends
end

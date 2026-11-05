.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __setjmp3
public loc_825fb9
public loc_825fcb
public loc_825fd3
public loc_825ff0
public loc_825ff4
.text segment byte public use32 'CODE'
__setjmp3:
mov edx, dword ptr [esp + 4]
mov dword ptr [edx], ebp
mov dword ptr [edx + 4], ebx
mov dword ptr [edx + 8], edi
mov dword ptr [edx + 0Ch], esi
mov dword ptr [edx + 010h], esp
mov eax, dword ptr [esp]
mov dword ptr [edx + 014h], eax
mov dword ptr [edx + 020h], 056433230h
mov dword ptr [edx + 024h], 0
mov eax, dword ptr fs:[0]
mov dword ptr [edx + 018h], eax
cmp eax, -1
jne short loc_825fb9
mov dword ptr [edx + 01Ch], 0FFFFFFFFh
jmp short loc_825ff4
loc_825fb9:
mov ecx, dword ptr [esp + 8]
or ecx, ecx
je short loc_825fcb
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [edx + 024h], eax
dec ecx
jne short loc_825fd3
loc_825fcb:
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [edx + 01Ch], eax
jmp short loc_825ff4
loc_825fd3:
mov eax, dword ptr [esp + 010h]
mov dword ptr [edx + 01Ch], eax
dec ecx
je short loc_825ff4
push esi
push edi
lea esi, [esp + 01Ch]
lea edi, [edx + 028h]
cmp ecx, 6
jbe short loc_825ff0
mov ecx, 6
loc_825ff0:
rep movsd
pop edi
pop esi
loc_825ff4:
sub eax, eax
ret
db 0CCh
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN12CLoadMonitorC2Ev
public loc_53cfd8
.text segment byte public use32 'CODE'
_ZN12CLoadMonitorC2Ev:
mov edx, ecx
push ebx
xor eax, eax
mov ecx, 1
push ebp
push esi
mov dword ptr [edx], eax
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 014h], eax
mov byte ptr [edx + 01Ch], cl
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push edi
mov dword ptr [edx + 020h], ecx
mov dword ptr [edx + 024h], eax
mov dword ptr [edx + 028h], eax
lea ebx, [edx + 09Ch]
lea esi, [edx + 08Ch]
mov ebp, 4
loc_53cfd8:
mov dword ptr [esi - 040h], eax
mov dword ptr [esi], eax
mov edi, ebx
xor eax, eax
mov ecx, 8
add esi, 4
add ebx, 020h
dec ebp
rep stosd
jne short loc_53cfd8
pop edi
pop esi
pop ebp
mov dword ptr [edx + 0Ch], eax
mov dword ptr [edx + 010h], eax
mov dword ptr [edx + 06Ch], 041700000h
mov dword ptr [edx + 070h], 041A00000h
mov dword ptr [edx + 074h], 041200000h
mov dword ptr [edx + 078h], 042480000h
mov eax, edx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end

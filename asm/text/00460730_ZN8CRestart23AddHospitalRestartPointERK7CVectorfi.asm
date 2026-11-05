.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CRestart21HospitalRestartPointsE:byte
extern _ZN8CRestart23HospitalRestartHeadingsE:byte
extern _ZN8CRestart24HospitalRestartWhenToUseE:byte
extern _ZN8CRestart24NumberOfHospitalRestartsE:byte
public _ZN8CRestart23AddHospitalRestartPointERK7CVectorfi
.text segment byte public use32 'CODE'
_ZN8CRestart23AddHospitalRestartPointERK7CVectorfi:
mov cx, word ptr ds:[_ZN8CRestart24NumberOfHospitalRestartsE]
fld dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
movzx eax, cx
push edi
mov edi, dword ptr [esi]
lea edx, [eax + eax*2]
lea edx, [edx*4 + _ZN8CRestart21HospitalRestartPointsE]
mov dword ptr [edx], edi
mov edi, dword ptr [esi + 4]
mov dword ptr [edx + 4], edi
mov esi, dword ptr [esi + 8]
mov dword ptr [edx + 8], esi
mov edx, dword ptr [esp + 014h]
fstp dword ptr [eax*4 + _ZN8CRestart23HospitalRestartHeadingsE]
inc cx
pop edi
mov dword ptr [eax*4 + _ZN8CRestart24HospitalRestartWhenToUseE], edx
mov word ptr ds:[_ZN8CRestart24NumberOfHospitalRestartsE], cx
pop esi
ret
db 090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CAEWaterCannonAudioEntity10InitialiseEP12CWaterCannon:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_c80700:byte
extern unk_c80702:byte
extern unk_c80704:byte
extern unk_c80706:byte
extern unk_c80708:byte
extern unk_c8070a:byte
extern unk_c8070c:byte
extern unk_c8070e:byte
extern unk_c80710:byte
extern unk_c80712:byte
extern unk_c80714:byte
extern unk_c80716:byte
extern unk_c80718:byte
extern unk_c8071a:byte
extern unk_c8071c:byte
extern unk_c8071e:byte
extern unk_c80720:byte
extern unk_c80722:byte
public _ZN12CWaterCannon4InitEv
.text segment byte public use32 'CODE'
_ZN12CWaterCannon4InitEv:
mov edx, ecx
mov dword ptr [edx], 0
mov word ptr [edx + 4], 0
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [edx + 8], eax
xor eax, eax
push edi
lea edi, [edx + 030Ch]
mov ecx, 8
rep stosd
mov word ptr ds:[unk_c80700], ax
mov ecx, 1
mov word ptr ds:[unk_c80702], cx
mov word ptr ds:[unk_c80706], cx
mov eax, 2
mov ecx, 5
mov word ptr ds:[unk_c80704], ax
mov word ptr ds:[unk_c8070a], ax
mov word ptr ds:[unk_c8070e], cx
mov eax, 6
mov word ptr ds:[unk_c80712], cx
mov ecx, 9
mov word ptr ds:[unk_c80710], ax
mov word ptr ds:[unk_c80716], ax
mov eax, 0Ah
mov word ptr ds:[unk_c8071a], cx
mov word ptr ds:[unk_c8071e], cx
push edx
lea ecx, [edx + 032Ch]
mov word ptr ds:[unk_c80708], 3
mov word ptr ds:[unk_c8070c], 4
mov word ptr ds:[unk_c80714], 7
mov word ptr ds:[unk_c80718], 8
mov word ptr ds:[unk_c8071c], ax
mov word ptr ds:[unk_c80720], 0Bh
mov word ptr ds:[unk_c80722], ax
call near ptr _ZN25CAEWaterCannonAudioEntity10InitialiseEP12CWaterCannon
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

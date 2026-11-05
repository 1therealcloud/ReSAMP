.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CScripted2dEffects14ms_effectPairsE:byte
extern _ZN20CScriptedEffectPairs5FlushEv:near
extern g_pedQueues:byte
extern unk_c39fe0:byte
extern unk_c3a020:byte
extern unk_c3a120:byte
extern unk_c3a1a0:byte
extern unk_c3a200:byte
public _ZN18CScripted2dEffects4InitEv
public loc_6fa710
public loc_6fa730
.text segment byte public use32 'CODE'
_ZN18CScripted2dEffects4InitEv:
push ebx
push ebp
push esi
push edi
xor ebx, ebx
xor esi, esi
mov ecx, offset _ZN18CScripted2dEffects14ms_effectPairsE
mov edi, offset unk_c3a200
or ebp, 0FFFFFFFFh
jmp short loc_6fa710
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_6fa710:
mov byte ptr [esi + unk_c3a1a0], bl
mov word ptr [esi*2 + unk_c3a120], 1
mov dword ptr [esi*4 + unk_c3a020], ebp
xor eax, eax
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6fa730:
mov dword ptr [edi + eax*4], ebp
mov dword ptr [edi + eax*4 + 010h], ebp
inc eax
cmp eax, 4
jl short loc_6fa730
mov byte ptr [edi + 020h], bl
call near ptr _ZN20CScriptedEffectPairs5FlushEv
mov byte ptr [esi + unk_c39fe0], bl
mov dword ptr [esi*4 + g_pedQueues], 0BF800000h
inc esi
add edi, 024h
add ecx, 094h
cmp esi, 040h
jl short loc_6fa710
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end

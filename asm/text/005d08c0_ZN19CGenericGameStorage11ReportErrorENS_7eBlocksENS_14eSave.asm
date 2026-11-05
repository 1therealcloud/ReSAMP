.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aAudioScriptObj:byte
extern aCarGenerators:byte
extern aGamelogic:byte
extern aGangs_0:byte
extern aGangwars:byte
extern aGarages:byte
extern aIpls:byte
extern aLoadingErrorS:byte
extern aLoadingSyncErr:byte
extern aPaths:byte
extern aPedGenerators:byte
extern aPedTypes:byte
extern aPhoneinfo:byte
extern aPickups:byte
extern aPlayerinfo:byte
extern aPools:byte
extern aRadar:byte
extern aRestart:byte
extern aSavingErrorS:byte
extern aScripts:byte
extern aSetPieces:byte
extern aShopping:byte
extern aSimple_variables:byte
extern aStats:byte
extern aStreaming:byte
extern aStuntjumps:byte
extern aTags:byte
extern aUser3dmarkers:byte
extern aZones:byte
extern sprintf:near
extern unk_86b9b4:byte
extern unk_86b9b8:byte
extern unk_86b9bc:byte
extern unk_86b9c4:byte
extern unk_86b9c8:byte
extern unk_86b9ca:byte
extern unk_86b9d0:byte
extern unk_86b9d4:byte
extern unk_86b9dc:byte
extern unk_86b9e0:byte
extern unk_86b9e8:byte
extern unk_86b9f0:byte
extern unk_86b9f8:byte
extern unk_86b9fc:byte
extern unk_86ba04:byte
extern unk_86ba08:byte
extern unk_86ba10:byte
extern unk_86ba14:byte
extern unk_86ba16:byte
extern unk_86ba1c:byte
extern unk_86ba24:byte
extern unk_86ba28:byte
extern unk_86ba2a:byte
extern unk_86ba44:byte
extern unk_86ba48:byte
extern unk_86ba4c:byte
extern unk_86ba4e:byte
extern unk_86ba54:byte
extern unk_86ba58:byte
extern unk_86ba5c:byte
extern unk_86ba5e:byte
extern unk_86ba64:byte
extern unk_86ba6c:byte
extern unk_86ba74:byte
extern unk_86ba7c:byte
extern unk_86ba84:byte
extern unk_86ba88:byte
extern unk_86ba90:byte
extern unk_86ba98:byte
extern unk_86baa0:byte
extern unk_86baa4:byte
extern unk_86baac:byte
extern unk_86bab4:byte
extern unk_86babc:byte
extern unk_86bac4:byte
extern unk_86bac8:byte
extern unk_86bacc:byte
extern unk_86bad0:byte
public _ZN19CGenericGameStorage11ReportErrorENS_7eBlocksENS_14eSaveLoadErrorE
public loc_5d08da
public loc_5d090b
public loc_5d0923
public loc_5d093e
public loc_5d0956
public loc_5d097a
public loc_5d0994
public loc_5d09ad
public loc_5d09d1
public loc_5d09e9
public loc_5d0a03
public loc_5d0a1e
public loc_5d0a38
public loc_5d0a6f
public loc_5d0aa7
public loc_5d0ac0
public loc_5d0aed
public loc_5d0b08
public loc_5d0b35
public loc_5d0b59
public loc_5d0b7d
public loc_5d0b96
public loc_5d0bae
public loc_5d0bcd
public loc_5d0bec
public loc_5d0c17
public loc_5d0c3b
public loc_5d0c3f
public loc_5d0c6f
public loc_5d0c8d
public loc_5d0ca4
public loc_5d0cac
.text segment byte public use32 'CODE'
_ZN19CGenericGameStorage11ReportErrorENS_7eBlocksENS_14eSaveLoadErrorE:
mov eax, dword ptr [esp + 4]
sub esp, 08Ch
cmp eax, 01Bh
db 0Fh,087h,06Ch,03h,00h,00h ; ja 0x5d0c3f
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5d0cac]
dd offset loc_5d0cac
loc_5d08da:
mov eax, dword ptr ds:[aSimple_variables]
mov ecx, dword ptr ds:[unk_86bac4]
mov edx, dword ptr ds:[unk_86bac8]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr ds:[unk_86bacc]
mov dword ptr [esp + 4], ecx
mov cl, byte ptr ds:[unk_86bad0]
mov dword ptr [esp + 0Ch], eax
mov byte ptr [esp + 010h], cl
jmp near ptr loc_5d0c3b
loc_5d090b:
mov edx, dword ptr ds:[aScripts]
mov eax, dword ptr ds:[unk_86babc]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov dword ptr [esp + 4], eax
jmp near ptr loc_5d0c3f
loc_5d0923:
mov ecx, dword ptr ds:[aPools]
mov dx, word ptr ds:[unk_86bab4]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov word ptr [esp + 4], dx
jmp near ptr loc_5d0c3f
loc_5d093e:
mov eax, dword ptr ds:[aGarages]
mov ecx, dword ptr ds:[unk_86baac]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov dword ptr [esp + 4], ecx
jmp near ptr loc_5d0c3f
loc_5d0956:
mov edx, dword ptr ds:[aGamelogic]
mov eax, dword ptr ds:[unk_86baa0]
mov cx, word ptr ds:[unk_86baa4]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov dword ptr [esp + 4], eax
mov word ptr [esp + 8], cx
jmp near ptr loc_5d0c3f
loc_5d097a:
mov edx, dword ptr ds:[aPaths]
mov ax, word ptr ds:[unk_86ba98]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov word ptr [esp + 4], ax
jmp near ptr loc_5d0c3f
loc_5d0994:
mov ecx, dword ptr ds:[aPickups]
mov edx, dword ptr ds:[unk_86ba90]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov dword ptr [esp + 4], edx
jmp near ptr loc_5d0c3f
loc_5d09ad:
mov eax, dword ptr ds:[aPhoneinfo]
mov ecx, dword ptr ds:[unk_86ba84]
mov dx, word ptr ds:[unk_86ba88]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov dword ptr [esp + 4], ecx
mov word ptr [esp + 8], dx
jmp near ptr loc_5d0c3f
loc_5d09d1:
mov eax, dword ptr ds:[aRestart]
mov ecx, dword ptr ds:[unk_86ba7c]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov dword ptr [esp + 4], ecx
jmp near ptr loc_5d0c3f
loc_5d09e9:
mov edx, dword ptr ds:[aRadar]
mov ax, word ptr ds:[unk_86ba74]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov word ptr [esp + 4], ax
jmp near ptr loc_5d0c3f
loc_5d0a03:
mov ecx, dword ptr ds:[aZones]
mov dx, word ptr ds:[unk_86ba6c]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov word ptr [esp + 4], dx
jmp near ptr loc_5d0c3f
loc_5d0a1e:
mov eax, dword ptr ds:[aGangs_0]
mov cx, word ptr ds:[unk_86ba64]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov word ptr [esp + 4], cx
jmp near ptr loc_5d0c3f
loc_5d0a38:
mov edx, dword ptr ds:[aCarGenerators]
mov eax, dword ptr ds:[unk_86ba54]
mov ecx, dword ptr ds:[unk_86ba58]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov dx, word ptr ds:[unk_86ba5c]
mov dword ptr [esp + 4], eax
mov al, byte ptr ds:[unk_86ba5e]
mov dword ptr [esp + 8], ecx
mov word ptr [esp + 0Ch], dx
mov byte ptr [esp + 0Eh], al
jmp near ptr loc_5d0c3f
loc_5d0a6f:
mov ecx, dword ptr ds:[aPedGenerators]
mov edx, dword ptr ds:[unk_86ba44]
mov eax, dword ptr ds:[unk_86ba48]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov cx, word ptr ds:[unk_86ba4c]
mov dword ptr [esp + 4], edx
mov dl, byte ptr ds:[unk_86ba4e]
mov dword ptr [esp + 8], eax
mov word ptr [esp + 0Ch], cx
mov byte ptr [esp + 0Eh], dl
jmp near ptr loc_5d0c3f
loc_5d0aa7:
push esi
push edi
mov ecx, 5
mov esi, offset aAudioScriptObj
lea edi, [esp + 8]
rep movsd
pop edi
pop esi
jmp near ptr loc_5d0c3f
loc_5d0ac0:
mov eax, dword ptr ds:[aPlayerinfo]
mov ecx, dword ptr ds:[unk_86ba24]
mov dx, word ptr ds:[unk_86ba28]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov al, byte ptr ds:[unk_86ba2a]
mov dword ptr [esp + 4], ecx
mov word ptr [esp + 8], dx
mov byte ptr [esp + 0Ah], al
jmp near ptr loc_5d0c3f
loc_5d0aed:
mov ecx, dword ptr ds:[aStats]
mov dx, word ptr ds:[unk_86ba1c]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov word ptr [esp + 4], dx
jmp near ptr loc_5d0c3f
loc_5d0b08:
mov eax, dword ptr ds:[aSetPieces]
mov ecx, dword ptr ds:[unk_86ba10]
mov dx, word ptr ds:[unk_86ba14]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov al, byte ptr ds:[unk_86ba16]
mov dword ptr [esp + 4], ecx
mov word ptr [esp + 8], dx
mov byte ptr [esp + 0Ah], al
jmp near ptr loc_5d0c3f
loc_5d0b35:
mov ecx, dword ptr ds:[aStreaming]
mov edx, dword ptr ds:[unk_86ba04]
mov ax, word ptr ds:[unk_86ba08]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov dword ptr [esp + 4], edx
mov word ptr [esp + 8], ax
jmp near ptr loc_5d0c3f
loc_5d0b59:
mov ecx, dword ptr ds:[aPedTypes]
mov edx, dword ptr ds:[unk_86b9f8]
mov ax, word ptr ds:[unk_86b9fc]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov dword ptr [esp + 4], edx
mov word ptr [esp + 8], ax
jmp near ptr loc_5d0c3f
loc_5d0b7d:
mov ecx, dword ptr ds:[aTags]
mov dl, byte ptr ds:[unk_86b9f0]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov byte ptr [esp + 4], dl
jmp near ptr loc_5d0c3f
loc_5d0b96:
mov eax, dword ptr ds:[aIpls]
mov cl, byte ptr ds:[unk_86b9e8]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov byte ptr [esp + 4], cl
jmp near ptr loc_5d0c3f
loc_5d0bae:
mov edx, dword ptr ds:[aShopping]
mov eax, dword ptr ds:[unk_86b9dc]
mov cl, byte ptr ds:[unk_86b9e0]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov dword ptr [esp + 4], eax
mov byte ptr [esp + 8], cl
jmp short loc_5d0c3f
loc_5d0bcd:
mov edx, dword ptr ds:[aGangwars]
mov eax, dword ptr ds:[unk_86b9d0]
mov cl, byte ptr ds:[unk_86b9d4]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov dword ptr [esp + 4], eax
mov byte ptr [esp + 8], cl
jmp short loc_5d0c3f
loc_5d0bec:
mov edx, dword ptr ds:[aStuntjumps]
mov eax, dword ptr ds:[unk_86b9c4]
mov cx, word ptr ds:[unk_86b9c8]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov dl, byte ptr ds:[unk_86b9ca]
mov dword ptr [esp + 4], eax
mov word ptr [esp + 8], cx
mov byte ptr [esp + 0Ah], dl
jmp short loc_5d0c3f
loc_5d0c17:
mov eax, dword ptr ds:[aUser3dmarkers]
mov ecx, dword ptr ds:[unk_86b9b4]
mov edx, dword ptr ds:[unk_86b9b8]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov ax, word ptr ds:[unk_86b9bc]
mov dword ptr [esp + 4], ecx
mov word ptr [esp + 0Ch], ax
loc_5d0c3b:
mov dword ptr [esp + 8], edx
loc_5d0c3f:
mov eax, dword ptr [esp + 094h]
sub eax, 0
je short loc_5d0c8d
dec eax
je short loc_5d0c6f
dec eax
jne short loc_5d0ca4
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push ecx
lea edx, [esp + 02Ch]
push offset aSavingErrorS
push edx
call near ptr sprintf
add esp, 0Ch
add esp, 08Ch
ret
loc_5d0c6f:
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
lea ecx, [esp + 02Ch]
push offset aLoadingErrorS
push ecx
call near ptr sprintf
add esp, 0Ch
add esp, 08Ch
ret
loc_5d0c8d:
db 08Dh,054h,024h,00h ; lea edx, [esp]
push edx
lea eax, [esp + 02Ch]
push offset aLoadingSyncErr
push eax
call near ptr sprintf
add esp, 0Ch
loc_5d0ca4:
add esp, 08Ch
ret
nop
loc_5d0cac:
dd offset loc_5d08da
dd offset loc_5d090b
dd offset loc_5d0923
dd offset loc_5d093e
dd offset loc_5d0956
dd offset loc_5d097a
dd offset loc_5d0994
dd offset loc_5d09ad
dd offset loc_5d09d1
dd offset loc_5d09e9
dd offset loc_5d0a03
dd offset loc_5d0a1e
dd offset loc_5d0a38
dd offset loc_5d0a6f
dd offset loc_5d0aa7
dd offset loc_5d0ac0
dd offset loc_5d0aed
dd offset loc_5d0b08
dd offset loc_5d0b35
dd offset loc_5d0b59
dd offset loc_5d0b7d
dd offset loc_5d0b96
dd offset loc_5d0bae
dd offset loc_5d0bcd
dd offset loc_5d0bec
dd offset loc_5d0c3f
dd offset loc_5d0c3f
dd offset loc_5d0c17
nop
nop
nop
nop
.text ends
end
